import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

import 'data_repository.dart';

/// Handles Firebase accounts and the minimal, self-owned constituent profile.
/// Application records continue to use the local DataRepository for now.
class FirebaseAccountService {
  static const String _profilesCollection = 'users';

  final FirebaseAuth? _authOverride;
  final FirebaseFirestore? _firestoreOverride;

  FirebaseAccountService({FirebaseAuth? auth, FirebaseFirestore? firestore})
    : _authOverride = auth,
      _firestoreOverride = firestore;

  FirebaseAuth get _auth => _authOverride ?? FirebaseAuth.instance;
  FirebaseFirestore get _firestore =>
      _firestoreOverride ?? FirebaseFirestore.instance;

  Future<UserAccount> createConstituent({
    required String fullName,
    required String email,
    required String mobileNumber,
    required String barangay,
    required String password,
  }) async {
    final normalizedEmail = email.trim().toLowerCase();
    final credential = await _auth.createUserWithEmailAndPassword(
      email: normalizedEmail,
      password: password,
    );
    final user = credential.user;
    if (user == null) {
      throw StateError('Firebase did not return the new user account.');
    }

    final profile = <String, dynamic>{
      'uid': user.uid,
      'fullName': fullName.trim(),
      'email': normalizedEmail,
      'mobileNumber': mobileNumber.trim(),
      'barangay': barangay,
      'role': 'constituent',
      'createdAt': FieldValue.serverTimestamp(),
    };

    try {
      await user.updateDisplayName(fullName.trim());
      await _firestore
          .collection(_profilesCollection)
          .doc(user.uid)
          .set(profile);
    } catch (_) {
      await _auth.signOut();
      try {
        await user.delete();
      } on FirebaseAuthException {
        // Keep the original profile-write error for the sign-up screen.
      }
      rethrow;
    }

    return UserAccount(
      id: user.uid,
      fullName: fullName.trim(),
      mobileNumber: mobileNumber.trim(),
      barangay: barangay,
      role: UserRole.constituent,
    );
  }

  Future<UserAccount?> signInConstituent({
    required String email,
    required String password,
  }) async {
    final credential = await _auth.signInWithEmailAndPassword(
      email: email.trim().toLowerCase(),
      password: password,
    );
    final user = credential.user;
    if (user == null) return null;

    final snapshot = await _firestore
        .collection(_profilesCollection)
        .doc(user.uid)
        .get();
    final profile = snapshot.data();
    if (!snapshot.exists ||
        profile == null ||
        profile['role'] != 'constituent') {
      await _auth.signOut();
      return null;
    }

    return UserAccount(
      id: user.uid,
      fullName:
          profile['fullName'] as String? ?? user.displayName ?? 'Resident',
      mobileNumber: profile['mobileNumber'] as String? ?? '',
      barangay: profile['barangay'] as String? ?? '',
      role: UserRole.constituent,
    );
  }

  Future<void> signOut() => _auth.signOut();
}
