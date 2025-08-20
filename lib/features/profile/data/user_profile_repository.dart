import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../auth/data/auth_repository.dart';
import 'user_profile.dart';

final firestoreProvider = Provider<FirebaseFirestore>((_) => FirebaseFirestore.instance);

class UserProfileRepository {
  UserProfileRepository(this._db);
  final FirebaseFirestore _db;

  Future<void> upsert(UserProfile p) =>
      _db.collection('users').doc(p.uid).set(p.toMap(), SetOptions(merge: true));

  Stream<UserProfile?> watchMe(String uid) => _db.collection('users').doc(uid).snapshots()
      .map((d) => d.exists ? UserProfile.fromMap(d.data()!) : null);
}

final userProfileRepoProvider = Provider<UserProfileRepository>(
      (ref) => UserProfileRepository(ref.watch(firestoreProvider)),
);
