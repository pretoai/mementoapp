import 'dart:io';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:path/path.dart' as path;

final storageServiceProvider = Provider<StorageService>((ref) => StorageService());

class StorageService {
  final FirebaseStorage _storage = FirebaseStorage.instance;

  Future<String> uploadPhoto({
    required String userId,
    required String storyId,
    required File photo,
    void Function(double)? onProgress,
  }) async {
    try {
      final fileName = path.basename(photo.path);
      final destination = 'users/$userId/stories/$storyId/$fileName';
      final ref = _storage.ref(destination);

      final uploadTask = ref.putFile(photo);

      if (onProgress != null) {
        uploadTask.snapshotEvents.listen((TaskSnapshot snapshot) {
          final progress = snapshot.bytesTransferred / snapshot.totalBytes;
          onProgress(progress);
        });
      }

      final snapshot = await uploadTask;
      return await snapshot.ref.getDownloadURL();
    } catch (e) {
      debugPrint('Photo upload error: $e');
      rethrow;
    }
  }

  Future<void> deletePhoto(String photoUrl) async {
    try {
      final ref = _storage.refFromURL(photoUrl);
      await ref.delete();
    } catch (e) {
      debugPrint('Photo deletion error: $e');
      rethrow;
    }
  }

  Future<void> deleteStoryPhotos({
    required String userId,
    required String storyId,
  }) async {
    try {
      final ref = _storage.ref('users/$userId/stories/$storyId');
      final result = await ref.listAll();
      
      await Future.wait(
        result.items.map((item) => item.delete()),
      );
    } catch (e) {
      debugPrint('Story photos deletion error: $e');
      rethrow;
    }
  }
} 