import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final firestoreServiceProvider = Provider<FirestoreService>((ref) => FirestoreService());

class FirestoreService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  Future<void> createStory({
    required String userId,
    required String storyId,
    required Map<String, dynamic> storyData,
  }) async {
    try {
      await _firestore
          .collection('users')
          .doc(userId)
          .collection('stories')
          .doc(storyId)
          .set(storyData);
    } catch (e) {
      debugPrint('Create story error: $e');
      rethrow;
    }
  }

  Future<void> updateStory({
    required String userId,
    required String storyId,
    required Map<String, dynamic> storyData,
  }) async {
    try {
      await _firestore
          .collection('users')
          .doc(userId)
          .collection('stories')
          .doc(storyId)
          .update(storyData);
    } catch (e) {
      debugPrint('Update story error: $e');
      rethrow;
    }
  }

  Future<Map<String, dynamic>?> getStory({
    required String userId,
    required String storyId,
  }) async {
    try {
      final doc = await _firestore
          .collection('users')
          .doc(userId)
          .collection('stories')
          .doc(storyId)
          .get();
      return doc.data();
    } catch (e) {
      debugPrint('Get story error: $e');
      rethrow;
    }
  }

  Stream<QuerySnapshot> getUserStories(String userId) {
    try {
      return _firestore
          .collection('users')
          .doc(userId)
          .collection('stories')
          .orderBy('createdAt', descending: true)
          .snapshots();
    } catch (e) {
      debugPrint('Get user stories error: $e');
      rethrow;
    }
  }

  Future<void> deleteStory({
    required String userId,
    required String storyId,
  }) async {
    try {
      await _firestore
          .collection('users')
          .doc(userId)
          .collection('stories')
          .doc(storyId)
          .delete();
    } catch (e) {
      debugPrint('Delete story error: $e');
      rethrow;
    }
  }

  Future<void> updateUserProfile({
    required String userId,
    required Map<String, dynamic> userData,
  }) async {
    try {
      await _firestore
          .collection('users')
          .doc(userId)
          .set(userData, SetOptions(merge: true));
    } catch (e) {
      debugPrint('Update user profile error: $e');
      rethrow;
    }
  }
} 