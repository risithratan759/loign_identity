import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:my_card/app_user.dart';

class FirebaseService {
  final _auth = FirebaseAuth.instance;
  final _db = FirebaseFirestore.instance;

  /// SIGN UP
  Future<AppUser> signup(
      {required String name,
      required String email,
      required String password}) async {
    
    final cred = await _auth.createUserWithEmailAndPassword(
      email: email,
      password: password,
    );

    final user = AppUser(
      uid: cred.user!.uid,
      name: name,
      email: email,
      createdAt: DateTime.now(),
    );

    await _db.collection('users').doc(user.uid).set(user.toMap());

    return user;
  }

  /// LOGIN
  Future<AppUser> login(String email, String password) async {
    final cred = await _auth.signInWithEmailAndPassword(
        email: email, password: password);

    final doc =
        await _db.collection('users').doc(cred.user!.uid).get();

    return AppUser.fromMap(cred.user!.uid, doc.data()!);
  }

  /// SEND RESET EMAIL
  Future<void> resetPassword(String email) async {
    await _auth.sendPasswordResetEmail(email: email);
  }

  /// SIGN OUT
  Future<void> logout() async {
    await _auth.signOut();
  }
}
