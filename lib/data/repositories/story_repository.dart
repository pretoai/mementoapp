import 'dart:io';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/story_model.dart';

final storyRepositoryProvider = Provider<StoryRepository>((ref) => StoryRepository());

class StoryRepository {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final FirebaseStorage _storage = FirebaseStorage.instance;

  Future<List<String>> uploadPhotos(
    String userId,
    String storyId,
    List<String> photoPaths,
  ) async {
    final List<String> photoUrls = [];

    for (final path in photoPaths) {
      final file = File(path);
      final ref = _storage.ref().child('users/$userId/stories/$storyId/${DateTime.now().millisecondsSinceEpoch}');
      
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
    
    final docRef = _firestore.collection('stories').doc();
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

    await docRef.set(story.toFirestore());
    return story;
  }

  Future<void> deleteStory(String storyId) async {
    await _firestore.collection('stories').doc(storyId).delete();
  }

  Stream<List<Story>> getUserStories(String userId) {
    return _firestore
        .collection('stories')
        .where('userId', isEqualTo: userId)
        .orderBy('createdAt', descending: true)
        .snapshots()
        .map((snapshot) => 
          snapshot.docs.map((doc) => Story.fromFirestore(doc)).toList());
  }

  Future<Story?> getStory(String storyId) async {
    final doc = await _firestore.collection('stories').doc(storyId).get();
    if (!doc.exists) return null;
    return Story.fromFirestore(doc);
  }

  Future<void> updateStory(Story story) async {
    await _firestore
        .collection('stories')
        .doc(story.id)
        .update(story.toFirestore());
  }

  Stream<Story> getStoryById(String storyId) {
    return _firestore
        .collection('stories')
        .doc(storyId)
        .snapshots()
        .map((doc) => Story.fromFirestore(doc));
  }

  Future<void> toggleLike(String storyId, String userId) async {
    final storyRef = _firestore.collection('stories').doc(storyId);
    
    await _firestore.runTransaction((transaction) async {
      final storyDoc = await transaction.get(storyRef);
      final story = Story.fromFirestore(storyDoc);
      
      final likes = List<String>.from(story.likes);
      if (likes.contains(userId)) {
        likes.remove(userId);
      } else {
        likes.add(userId);
      }
      
      transaction.update(storyRef, {'likes': likes});
    });
  }

  Future<void> incrementViewCount(String storyId) async {
    final storyRef = _firestore.collection('stories').doc(storyId);
    await storyRef.update({
      'viewCount': FieldValue.increment(1),
    });
  }
} 