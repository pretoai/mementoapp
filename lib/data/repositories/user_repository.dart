import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../../core/services/firebase_service.dart';
import '../models/user_model.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../../core/services/secure_storage_service.dart';

final userRepositoryProvider = Provider<UserRepository>((ref) {
  return UserRepository(
    ref.watch(firebaseServiceProvider),
    ref.read(secureStorageProvider),
  );
});

class UserRepository {
  final FirebaseService _firebaseService;
  // ignore: unused_field
  final SecureStorageService _secureStorage;
  final FirebaseAuth _auth = FirebaseAuth.instance;

  UserRepository(this._firebaseService, this._secureStorage);

  Future<UserModel> signIn(String email, String password) async {
    final userCredential = await _firebaseService.signInWithEmailAndPassword(
      email,
      password,
    );
    final user = await getUserById(userCredential.user!.uid);
    return user;
  }

  Future<UserModel> signInWithGoogle() async {
    final userCredential = await _firebaseService.signInWithGoogle();
    final user = userCredential.user!;
    
    try {
      // Try to get existing user profile
      return await getUserById(user.uid);
    } catch (e) {
      // If user doesn't exist, create a new profile
      final newUser = UserModel(
        id: user.uid,
        email: user.email!,
        name: user.displayName ?? user.email!.split('@')[0],
        photoUrl: user.photoURL,
        createdAt: DateTime.now(),
        updatedAt: DateTime.now(),
      );

      await _firebaseService.createUserProfile(newUser.id, newUser.toJson());
      return newUser;
    }
  }

  Future<UserModel> signUp(String email, String password, String name) async {
    final userCredential = await _firebaseService.createUserWithEmailAndPassword(
      email,
      password,
    );
    
    final newUser = UserModel(
      id: userCredential.user!.uid,
      email: email,
      name: name,
      createdAt: DateTime.now(),
      updatedAt: DateTime.now(),
    );

    await _firebaseService.createUserProfile(newUser.id, newUser.toJson());
    return newUser;
  }

  Future<void> signOut() async {
    await _firebaseService.signOut();
  }

  Future<void> resetPassword(String email) async {
    await _firebaseService.resetPassword(email);
  }

  Future<UserModel> getUserById(String userId) async {
    final doc = await _firebaseService.getUserProfile(userId);
    if (!doc.exists) {
      throw Exception('User not found');
    }
    return UserModel.fromJson({'id': doc.id, ...doc.data() as Map<String, dynamic>});
  }

  Future<void> updateUser(String userId, Map<String, dynamic> data) async {
    await _firebaseService.updateUser(userId, {
      ...data,
      'updatedAt': FieldValue.serverTimestamp(),
    });
  }

  Future<void> createUser(String userId, UserModel user) async {
    await _firebaseService.createUser(userId, {
      ...user.toJson(),
      'id': userId,
      'createdAt': FieldValue.serverTimestamp(),
      'updatedAt': FieldValue.serverTimestamp(),
    });
  }

  Future<void> updateProfilePhoto(String userId, String photoUrl) async {
    await updateUser(userId, {'photoUrl': photoUrl});
  }

  Future<String> uploadProfilePhoto(String userId, String filePath) async {
    final photoUrl = await _firebaseService.uploadProfilePhoto(userId, filePath);
    await updateProfilePhoto(userId, photoUrl);
    return photoUrl;
  }

  Future<void> toggleFavoriteStory(String userId, String storyId) async {
    final user = await getUserById(userId);
    final favorites = List<String>.from(user.favoriteStories);
    
    if (favorites.contains(storyId)) {
      favorites.remove(storyId);
    } else {
      favorites.add(storyId);
    }

    await updateUser(userId, {'favoriteStories': favorites});
  }

  Stream<UserModel> getUserStream(String userId) {
    return _firebaseService
        .getUserStream(userId)
        .map((doc) => UserModel.fromJson({
              'id': doc.id,
              ...doc.data() as Map<String, dynamic>,
            }));
  }

  User? get currentUser => _firebaseService.currentUser;

  Future<void> sendPasswordResetEmail(String email) async {
    try {
      await _auth.sendPasswordResetEmail(email: email);
    } catch (e) {
      throw Exception('Failed to send password reset email: ${e.toString()}');
    }
  }
} 