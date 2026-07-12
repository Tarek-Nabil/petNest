import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class AuthRepo {
  FirebaseAuth get _firebaseAuth => FirebaseAuth.instance;
  FirebaseFirestore get _firestore => FirebaseFirestore.instance;

  Future<UserCredential> login(String email, String password) async {
    try {
      return await _firebaseAuth.signInWithEmailAndPassword(
        email: email.trim(),
        password: password.trim(),
      );
    } catch (e) {
      final errStr = e.toString();
      if (errStr.contains('user-not-found') ||
          errStr.contains('invalid-credential') ||
          errStr.contains('INVALID_LOGIN_CREDENTIALS')) {
        throw 'Invalid email or password.';
      } else if (errStr.contains('wrong-password')) {
        throw 'Wrong password provided.';
      } else if (errStr.contains('invalid-email')) {
        throw 'The email address is not valid.';
      } else if (errStr.contains('network-request-failed')) {
        throw 'Network error. Please check your internet connection.';
      }
      throw 'Login failed: $e';
    }
  }

  Future<UserCredential> signUp(
    String email,
    String password,
    String name,
  ) async {
    try {
      UserCredential userCredential = await _firebaseAuth
          .createUserWithEmailAndPassword(
            email: email.trim(),
            password: password.trim(),
          );

      await userCredential.user?.updateDisplayName(name.trim());
      await userCredential.user?.reload();

      final uid = userCredential.user?.uid;
      if (uid != null) {
        await _firestore.collection('users').doc(uid).set({
          'uid': uid,
          'name': name.trim(),
          'email': email.trim(),
          'createdAt': FieldValue.serverTimestamp(),
        });
      }

      return userCredential;
    } catch (e) {
      final errStr = e.toString();
      if (errStr.contains('email-already-in-use')) {
        throw 'The account already exists for that email.';
      } else if (errStr.contains('weak-password')) {
        throw 'The password provided is too weak.';
      } else if (errStr.contains('invalid-email')) {
        throw 'The email address is not valid.';
      } else if (errStr.contains('network-request-failed')) {
        throw 'Network error. Please check your internet connection.';
      }
      throw 'Sign up failed: $e';
    }
  }

  Future<void> logout() async {
    await _firebaseAuth.signOut();
  }
}
