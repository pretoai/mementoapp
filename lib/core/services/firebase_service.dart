import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:firebase_crashlytics/firebase_crashlytics.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_sign_in/google_sign_in.dart';
import '../constants/app_constants.dart';
import '../../firebase_options.dart';
import 'dart:io';

final firebaseServiceProvider =
    Provider<FirebaseService>((ref) => FirebaseService());

class FirebaseService {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final FirebaseStorage _storage = FirebaseStorage.instance;

  User? get currentUser => _auth.currentUser;

  static Future<void> initialize() async {
    try {
      await Firebase.initializeApp(
        options: DefaultFirebaseOptions.currentPlatform,
      );

      // Enable Crashlytics in non-debug mode
      if (!kDebugMode) {
        await FirebaseCrashlytics.instance
            .setCrashlyticsCollectionEnabled(true);
        FlutterError.onError = FirebaseCrashlytics.instance.recordFlutterError;
      }
    } catch (e, stack) {
      debugPrint('Failed to initialize Firebase: $e');
      debugPrint(stack.toString());
      rethrow;
    }
  }

  // Auth Methods
  Future<UserCredential> signInWithEmailAndPassword(
      String email, String password) {
    return _auth.signInWithEmailAndPassword(email: email, password: password);
  }

  Future<UserCredential> signInWithGoogle() async {
    try {
      // Begin Google Sign In process
      final GoogleSignInAccount? googleUser = await GoogleSignIn().signIn();

      if (googleUser == null) {
        throw FirebaseAuthException(
          code: 'ERROR_ABORTED_BY_USER',
          message: 'Sign in aborted by user',
        );
      }

      try {
        // Obtain auth details from request
        final GoogleSignInAuthentication googleAuth =
            await googleUser.authentication;

        // Create a new credential
        final credential = GoogleAuthProvider.credential(
          accessToken: googleAuth.accessToken,
          idToken: googleAuth.idToken,
        );

        // Sign in to Firebase with the Google Auth credential
        return await _auth.signInWithCredential(credential);
      } catch (e) {
        debugPrint('Error during Google authentication: $e');
        if (e is PlatformException) {
          throw FirebaseAuthException(
            code: 'ERROR_GOOGLE_AUTH_FAILED',
            message: 'Google authentication failed: ${e.message}',
          );
        }
        rethrow;
      }
    } catch (e) {
      debugPrint('Error signing in with Google: $e');
      if (e is FirebaseAuthException) {
        rethrow;
      }
      throw FirebaseAuthException(
        code: 'ERROR_GOOGLE_SIGN_IN',
        message: 'Google sign in failed: $e',
      );
    }
  }

  Future<UserCredential> createUserWithEmailAndPassword(
      String email, String password) {
    return _auth.createUserWithEmailAndPassword(
        email: email, password: password);
  }

  Future<void> signOut() {
    return _auth.signOut();
  }

  Future<void> resetPassword(String email) {
    return _auth.sendPasswordResetEmail(email: email);
  }

  // Firestore Methods
  Future<void> createUserProfile(String userId, Map<String, dynamic> data) {
    return _firestore
        .collection(AppConstants.usersCollection)
        .doc(userId)
        .set(data, SetOptions(merge: true));
  }

  Future<DocumentSnapshot> getUserProfile(String userId) {
    return _firestore
        .collection(AppConstants.usersCollection)
        .doc(userId)
        .get();
  }

  Future<DocumentReference> createStory(
      String userId, Map<String, dynamic> storyData) {
    return _firestore.collection(AppConstants.storiesCollection).add({
      ...storyData,
      'userId': userId,
      'createdAt': FieldValue.serverTimestamp(),
    });
  }

  Future<void> updateStory(String storyId, Map<String, dynamic> data) {
    return _firestore
        .collection(AppConstants.storiesCollection)
        .doc(storyId)
        .update(data);
  }

  Future<void> deleteStory(String storyId) async {
    // First get the story to delete its photos
    final storyDoc = await _firestore
        .collection(AppConstants.storiesCollection)
        .doc(storyId)
        .get();

    if (storyDoc.exists) {
      final data = storyDoc.data() as Map<String, dynamic>;
      final photoUrls = List<String>.from(data['photoUrls'] ?? []);

      // Delete all photos from storage
      for (final url in photoUrls) {
        try {
          final ref = _storage.refFromURL(url);
          await ref.delete();
        } catch (e) {
          if (kDebugMode) {
            print('Error deleting photo: $e');
          }
        }
      }

      // Delete the story document
      await storyDoc.reference.delete();
    }
  }

  Future<void> incrementStoryViewCount(String storyId) {
    return _firestore
        .collection(AppConstants.storiesCollection)
        .doc(storyId)
        .update({
      'viewCount': FieldValue.increment(1),
    });
  }

  Future<void> toggleStoryLike(String storyId, String userId) async {
    final storyRef =
        _firestore.collection(AppConstants.storiesCollection).doc(storyId);
    final storyDoc = await storyRef.get();

    if (storyDoc.exists) {
      final likes = List<String>.from(storyDoc.data()?['likes'] ?? []);

      if (likes.contains(userId)) {
        likes.remove(userId);
      } else {
        likes.add(userId);
      }

      await storyRef.update({'likes': likes});
    }
  }

  Stream<QuerySnapshot> getUserStories(String userId) {
    return _firestore
        .collection(AppConstants.storiesCollection)
        .where('userId', isEqualTo: userId)
        .orderBy('createdAt', descending: true)
        .snapshots();
  }

  Stream<DocumentSnapshot> getStoryById(String storyId) {
    return _firestore
        .collection(AppConstants.storiesCollection)
        .doc(storyId)
        .snapshots();
  }

  // Storage Methods
  Future<String> uploadStoryPhoto(
      String userId, String filePath, String path) async {
    try {
      final file = File(filePath);
      if (!await file.exists()) {
        throw Exception('File does not exist: $filePath');
      }

      final ref = _storage
          .ref()
          .child(AppConstants.storyPhotosPath)
          .child(userId)
          .child(DateTime.now().millisecondsSinceEpoch.toString());

      final metadata = SettableMetadata(
        contentType: 'image/jpeg',
        customMetadata: {'userId': userId},
      );

      final uploadTask = await ref.putFile(file, metadata);
      return await uploadTask.ref.getDownloadURL();
    } catch (e, stack) {
      debugPrint('Failed to upload story photo: $e');
      debugPrint(stack.toString());
      rethrow;
    }
  }

  Future<String> uploadProfilePhoto(String userId, String filePath) async {
    try {
      final file = File(filePath);
      if (!await file.exists()) {
        throw Exception('File does not exist: $filePath');
      }

      final ref = _storage
          .ref()
          .child(AppConstants.userPhotosPath)
          .child(userId)
          .child('profile_photo');

      final metadata = SettableMetadata(
        contentType: 'image/jpeg',
        customMetadata: {'userId': userId},
      );

      final uploadTask = await ref.putFile(file, metadata);
      return await uploadTask.ref.getDownloadURL();
    } catch (e, stack) {
      debugPrint('Failed to upload profile photo: $e');
      debugPrint(stack.toString());
      rethrow;
    }
  }

  Future<void> deleteStoryPhoto(String photoUrl) async {
    final ref = _storage.refFromURL(photoUrl);
    await ref.delete();
  }

  Stream<DocumentSnapshot> getUserStream(String userId) {
    return _firestore
        .collection(AppConstants.usersCollection)
        .doc(userId)
        .snapshots();
  }

  Future<void> createUser(String userId, Map<String, dynamic> data) async {
    await _firestore
        .collection(AppConstants.usersCollection)
        .doc(userId)
        .set(data);
  }

  Future<void> updateUser(String userId, Map<String, dynamic> data) async {
    await _firestore
        .collection(AppConstants.usersCollection)
        .doc(userId)
        .update(data);
  }
}
