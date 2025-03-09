import 'dart:io';
import 'dart:convert';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/photo_metadata.dart';
import '../models/story_model.dart';
import '../../core/services/local_storage_service.dart';

final storyRepositoryProvider = Provider<StoryRepository>((ref) {
  return StoryRepository(
    firestore: FirebaseFirestore.instance,
    localStorage: ref.watch(localStorageServiceProvider),
  );
});

class StoryRepository {
  final FirebaseFirestore firestore;
  final LocalStorageService localStorage;
  final FirebaseStorage _storage = FirebaseStorage.instance;
  static const _localStoragePrefix = 'story_batch_';
  static const _pendingUploadsKey = 'pending_story_uploads';

  StoryRepository({
    required this.firestore,
    required this.localStorage,
  });

  Future<List<String>> uploadPhotos(
    String userId,
    String storyId,
    List<String> photoPaths,
  ) async {
    final List<String> photoUrls = [];

    for (final path in photoPaths) {
      final file = File(path);
      final ref = _storage.ref().child(
          'users/$userId/stories/$storyId/${DateTime.now().millisecondsSinceEpoch}');

      final uploadTask = await ref.putFile(file);
      final url = await uploadTask.ref.getDownloadURL();

      photoUrls.add(url);
    }

    return photoUrls;
  }

  Future<Story> createStory({
    required String userId,
    required String title,
    required String location,
    required DateTime date,
    required List<String> photoUrls,
    String narrative = '',
    List<String> tags = const [],
    String mood = '',
    List<String> people = const [],
  }) async {
    final now = DateTime.now();

    final docRef = firestore.collection('stories').doc();
    final story = Story(
      id: docRef.id,
      userId: userId,
      title: title,
      location: location,
      date: date,
      photoUrls: photoUrls,
      createdAt: now,
      updatedAt: now,
      narrative: narrative,
      tags: tags,
      mood: mood,
      people: people,
    );

    final storyData = {
      ...story.toFirestore(),
      'isProcessed': true,
    };

    await docRef.set(storyData);
    return story;
  }

  Future<void> deleteStory(String storyId) async {
    await firestore.collection('stories').doc(storyId).delete();
  }

  Stream<List<Story>> getUserStories(String userId) {
    return firestore
        .collection('stories')
        .where('userId', isEqualTo: userId)
        .where('isProcessed', isEqualTo: true)
        .orderBy('createdAt', descending: true)
        .snapshots()
        .map((snapshot) =>
            snapshot.docs.map((doc) => Story.fromFirestore(doc)).toList());
  }

  Future<Story?> getStory(String storyId) async {
    final doc = await firestore.collection('stories').doc(storyId).get();
    if (!doc.exists) return null;
    return Story.fromFirestore(doc);
  }

  Future<void> updateStory(Story story) async {
    await firestore
        .collection('stories')
        .doc(story.id)
        .update(story.toFirestore());
  }

  Stream<Story> getStoryById(String storyId) async* {
    // First, try to get the local version
    final localVersion = await getCurrentVersion(storyId);
    if (localVersion != null) {
      yield Story(
        id: storyId,
        userId: '', // Local stories don't need user ID
        title: localVersion.title,
        location: localVersion.location,
        date: localVersion.date,
        photoUrls: localVersion.localPhotoUrls,
        narrative: localVersion.narrative,
        tags: localVersion.tags,
        mood: localVersion.mood,
        people: localVersion.people,
        likes: const [],
        viewCount: 0,
        createdAt: localVersion.createdAt,
        updatedAt: localVersion.createdAt,
      );
    }

    // Then, listen to Firestore updates if it's a remote story
    final isSynced = localVersion?.isSynced ?? true;
    if (!isSynced) {
      await for (final doc
          in firestore.collection('stories').doc(storyId).snapshots()) {
        if (!doc.exists) continue;
        final data = doc.data()!;
        yield Story(
          id: doc.id,
          userId: data['userId'] ?? '',
          title: data['title'] ?? '',
          location: data['location'] ?? '',
          date:
              DateTime.parse(data['date'] ?? DateTime.now().toIso8601String()),
          photoUrls: List<String>.from(data['photoUrls'] ?? []),
          narrative: data['narrative'] ?? '',
          tags: List<String>.from(data['tags'] ?? []),
          mood: data['mood'] ?? '',
          people: List<String>.from(data['people'] ?? []),
          likes: List<String>.from(data['likes'] ?? []),
          viewCount: data['viewCount'] ?? 0,
          createdAt: DateTime.parse(
              data['createdAt'] ?? DateTime.now().toIso8601String()),
          updatedAt: DateTime.parse(
              data['updatedAt'] ?? DateTime.now().toIso8601String()),
        );
      }
    }
  }

  Future<void> incrementViewCount(String storyId) async {
    await firestore.collection('stories').doc(storyId).update({
      'viewCount': FieldValue.increment(1),
    });
  }

  Future<void> toggleLike(String storyId, String userId) async {
    final doc = await firestore.collection('stories').doc(storyId).get();
    final likes = List<String>.from(doc.data()?['likes'] ?? []);

    if (likes.contains(userId)) {
      likes.remove(userId);
    } else {
      likes.add(userId);
    }

    await firestore.collection('stories').doc(storyId).update({
      'likes': likes,
    });
  }

  // Create a story batch locally first
  Future<StoryBatch> createStoryBatch({
    required String userId,
    required List<PhotoMetadata> photos,
  }) async {
    final batch = StoryBatch(
      batchId: firestore.collection('stories').doc().id,
      photos: photos,
      createdAt: DateTime.now(),
      userId: userId,
    );

    await _saveLocally(batch);
    await _addToPendingUploads(batch.batchId);

    return batch;
  }

  // Save story batch locally
  Future<void> _saveLocally(StoryBatch batch) async {
    final story = Story(
      id: batch.batchId,
      userId: batch.userId,
      title: batch.generatedStory ?? 'New Story',
      location: batch.photos
              .firstWhere((p) => p.location != null,
                  orElse: () => batch.photos.first)
              .location ??
          'Unknown Location',
      date: batch.createdAt,
      narrative: batch.generatedStory ?? '',
      tags: batch.photos.expand((p) => p.detectedObjects).toSet().toList(),
      mood: batch.photos.map((p) => p.dominantMood).toSet().toList().join(', '),
      people: batch.photos.expand((p) => p.people).toSet().toList(),
      likes: const [],
      viewCount: 0,
      createdAt: batch.createdAt,
      updatedAt: batch.createdAt,
      photoUrls: batch.photos.map((p) => p.photoId).toList(),
    );

    await localStorage.saveStory(story, story.photoUrls);
  }

  // Add to pending uploads queue
  Future<void> _addToPendingUploads(String batchId) async {
    final prefs = await SharedPreferences.getInstance();
    final pending = prefs.getStringList(_pendingUploadsKey) ?? [];
    if (!pending.contains(batchId)) {
      pending.add(batchId);
      await prefs.setStringList(_pendingUploadsKey, pending);
    }
  }

  // Update story batch with generated story
  Future<void> updateStoryBatch(StoryBatch batch) async {
    await _saveLocally(batch);

    if (batch.isProcessed) {
      try {
        await _uploadToFirestore(batch);
        await _removeFromPendingUploads(batch.batchId);
      } catch (e) {
        print('Failed to upload story batch: $e');
        // Keep in pending uploads for retry
      }
    }
  }

  // Upload to Firestore
  Future<void> _uploadToFirestore(StoryBatch batch) async {
    await firestore
        .collection('stories')
        .doc(batch.batchId)
        .set(batch.toJson());
  }

  // Remove from pending uploads queue
  Future<void> _removeFromPendingUploads(String batchId) async {
    final prefs = await SharedPreferences.getInstance();
    final pending = prefs.getStringList(_pendingUploadsKey) ?? [];
    pending.remove(batchId);
    await prefs.setStringList(_pendingUploadsKey, pending);
  }

  // Get a story batch from local storage
  Future<StoryBatch?> getLocalStoryBatch(String batchId) async {
    final prefs = await SharedPreferences.getInstance();
    final data = prefs.getString('$_localStoragePrefix$batchId');
    if (data == null) return null;
    return StoryBatch.fromJson(json.decode(data));
  }

  // Get all pending uploads
  Future<List<String>> getPendingUploads() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getStringList(_pendingUploadsKey) ?? [];
  }

  // Sync pending uploads to Firestore
  Future<void> syncPendingUploads() async {
    final pending = await getPendingUploads();

    for (final batchId in pending) {
      final batch = await getLocalStoryBatch(batchId);
      if (batch != null && batch.isProcessed) {
        try {
          await _uploadToFirestore(batch);
          await _removeFromPendingUploads(batchId);
        } catch (e) {
          print('Failed to sync story batch $batchId: $e');
          // Keep in pending uploads for retry
        }
      }
    }
  }

  // Get processed story batches as stories
  Stream<List<Story>> getProcessedStoryBatches(String userId) {
    return firestore
        .collection('stories')
        .where('userId', isEqualTo: userId)
        .where('isProcessed', isEqualTo: true)
        .orderBy('createdAt', descending: true)
        .snapshots()
        .map((snapshot) => snapshot.docs.map((doc) {
              final batch = StoryBatch.fromJson(doc.data());
              final storyData = batch.generatedStory != null
                  ? json.decode(batch.generatedStory!)
                  : <String, dynamic>{};

              return Story(
                id: batch.batchId,
                userId: batch.userId,
                title: storyData['title'] as String? ?? 'Untitled Story',
                location:
                    storyData['location'] as String? ?? 'Unknown Location',
                date: batch.createdAt,
                photoUrls: batch.photos.map((p) => p.photoId).toList(),
                createdAt: batch.createdAt,
                updatedAt: batch.createdAt,
                narrative: storyData['narrative'] as String? ?? '',
                tags: List<String>.from(storyData['tags'] ?? []),
                mood: storyData['mood'] as String? ?? '',
                people: batch.photos.expand((p) => p.people).toSet().toList(),
                isPublic: true,
                likes: const [],
                viewCount: 0,
              );
            }).toList());
  }

  // Delete a story batch
  Future<void> deleteStoryBatch(String batchId) async {
    // Delete from Firestore
    await firestore.collection('stories').doc(batchId).delete();

    // Delete from local storage
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('$_localStoragePrefix$batchId');

    // Remove from pending uploads if present
    await _removeFromPendingUploads(batchId);
  }

  // Regenerate story with different parameters
  Future<void> regenerateStory(String batchId) async {
    final batch = await getLocalStoryBatch(batchId);
    if (batch == null) return;

    // Reset processing status
    final updatedBatch = batch.copyWith(
      isProcessed: false,
      generatedStory: null,
      error: null,
    );

    await _saveLocally(updatedBatch);
    await _addToPendingUploads(batchId);
  }

  Future<void> saveLocalStory(Story story, List<String> localPhotoUrls) async {
    await localStorage.saveStory(story, localPhotoUrls);
  }

  Future<void> syncStoryToFirestore(String storyId) async {
    try {
      print('Starting Firestore sync for story: $storyId');
      final version = await localStorage.getCurrentVersion(storyId);
      if (version == null) {
        print('No local version found for story: $storyId');
        return;
      }

      print('Found local version, syncing to Firestore...');
      // Only sync text content to Firestore
      await firestore.collection('stories').doc(storyId).set({
        'title': version.title,
        'location': version.location,
        'date': version.date.toIso8601String(),
        'people': version.people,
        'narrative': version.narrative,
        'tags': version.tags,
        'mood': version.mood,
        'createdAt': version.createdAt.toIso8601String(),
        'updatedAt': DateTime.now().toIso8601String(),
      }, SetOptions(merge: true));
      print('Story content synced to Firestore');

      await localStorage.markVersionAsSynced(version.id);
      print('Local version marked as synced');
    } catch (e) {
      print('Error syncing story to Firestore: $e');
      throw Exception('Failed to sync story to Firestore: $e');
    }
  }

  Future<List<StoryVersion>> getStoryVersions(String storyId) async {
    return localStorage.getStoryVersions(storyId);
  }

  Future<StoryVersion?> getCurrentVersion(String storyId) async {
    return localStorage.getCurrentVersion(storyId);
  }
}
