import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:soundapplication/model/profileModel.dart';
import 'package:soundapplication/model/user_model.dart';

class FirebaseService {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore db = FirebaseFirestore.instance;

  Future<UserCredential> register(String email, String password) async {
    final output = await _auth.createUserWithEmailAndPassword(
      email: email,
      password: password,
    );
    return output;
  }

  Future<UserCredential> login(String email, String password) async {
    final output = await _auth.signInWithEmailAndPassword(
      email: email,
      password: password,
    );
    return output;
  }

  Future<void> forgotPassword(String email) async {
    await _auth.sendPasswordResetEmail(email: email);
  }

  Future<void> logout() async {
    _auth.signOut();
  }

  User? getCurrentUser() {
    return _auth.currentUser;
  }

  Future<void> saveProfile(ProfileModel user) async {
    await db.collection("users").doc(user.uid).set(user.map());
  }

  Future<ProfileModel?> getProfile(String uid) async {
    final doc = await db.collection("users").doc(uid).get();
    if (!doc.exists) {
      return null;
    }
    else{
        return ProfileModel.fromMap(doc.data()!);
    }
  }
}
