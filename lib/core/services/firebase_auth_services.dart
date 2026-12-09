import 'dart:developer';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_facebook_auth/flutter_facebook_auth.dart';
import 'package:fruits_app/core/errors/exceptions.dart';
import 'package:fruits_app/generated/l10n.dart';
import 'package:google_sign_in/google_sign_in.dart';

class FirebaseAuthService {
  Future deleteUser() async {
    await FirebaseAuth.instance.currentUser?.delete();
  }

  /// Signs out of Firebase and any social provider used to sign in.
  Future<void> signOut() async {
    try {
      await GoogleSignIn().signOut();
    } catch (_) {}
    try {
      await FacebookAuth.instance.logOut();
    } catch (_) {}
    await FirebaseAuth.instance.signOut();
  }

  Future<User> registerUser(
      {required String email, required String password}) async {
    try {
      final credential =
          await FirebaseAuth.instance.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );
      return credential.user!;
    } on FirebaseAuthException catch (e) {
      if (e.code == 'weak-password') {
        throw CustomExceptions(message: S.current.weakPassword);
      } else if (e.code == 'email-already-in-use') {
        throw CustomExceptions(message: S.current.emailAlreadyInUse);
      }
      throw CustomExceptions(message: S.current.genericErrorTryLater);
    } catch (e) {
      throw CustomExceptions(message: S.current.genericErrorTryLater);
    }
  }

  Future<User> loginUser(
      {required String email, required String password}) async {
    try {
      final credential = await FirebaseAuth.instance
          .signInWithEmailAndPassword(email: email, password: password);
      return credential.user!;
    } on FirebaseAuthException catch (e) {
      log('Error in Firebase Auth LoginUser : ${e.toString()}');
      if (e.code == 'user-not-found') {
        throw CustomExceptions(message: S.current.userNotFound);
      } else if (e.code == 'wrong-password') {
        throw CustomExceptions(message: S.current.wrongEmailOrPassword);
      } else if (e.code == 'invalid-email') {
        throw CustomExceptions(message: S.current.invalidEmail);
      } else if (e.code == 'network-request-failed') {
        throw CustomExceptions(message: S.current.checkInternet);
      } else if (e.code == 'invalid-credential') {
        throw CustomExceptions(message: S.current.wrongEmailOrPassword);
      }
      log('Error in Firebase Auth LoginUser : ${e.toString()}');
      throw CustomExceptions(message: S.current.genericErrorTryLater);
    } catch (e) {
      log('Error in Firebase Auth LoginUser : ${e.toString()}');
      throw CustomExceptions(message: S.current.genericErrorTryLater);
    }
  }

  Future<User> signInWithGoogle() async {
    try {
      final GoogleSignInAccount? googleUser = await GoogleSignIn().signIn();
      final GoogleSignInAuthentication googleAuth =
          await googleUser!.authentication;
      final credential = GoogleAuthProvider.credential(
        accessToken: googleAuth.accessToken,
        idToken: googleAuth.idToken,
      );
      return (await FirebaseAuth.instance.signInWithCredential(credential))
          .user!;
    } on FirebaseAuthException catch (e) {
      if (e.code == 'account-exists-with-different-credential') {
        throw CustomExceptions(message: S.current.accountAlreadyRegistered);
      } else if (e.code == 'network-request-failed') {
        throw CustomExceptions(message: S.current.checkInternet);
      }
      log('Firebase Auth Google SignIn Error: ${e.toString()}');
      throw CustomExceptions(message: S.current.genericErrorTryLater);
    } catch (e) {
      log('Error in Firebase Auth LoginUser : ${e.toString()}');
      throw CustomExceptions(message: S.current.genericErrorTryLater);
    }
  }

  Future<User> signInWithFacebook() async {
    try {
      final LoginResult loginResult = await FacebookAuth.instance.login();
      final OAuthCredential facebookAuthCredential =
          FacebookAuthProvider.credential(loginResult.accessToken!.tokenString);

      // Once signed in, return the UserCredential
      return (await FirebaseAuth.instance
              .signInWithCredential(facebookAuthCredential))
          .user!;
    } on FirebaseAuthException catch (e) {
      log('Firebase Auth Facebook SignIn Error: ${e.toString()}');
      throw CustomExceptions(message: S.current.genericErrorTryLater);
    } catch (e) {
      log('Firebase Auth Facebook SignIn Error: ${e.toString()}');
      throw CustomExceptions(message: S.current.genericErrorTryLater);
    }
  }

  bool isLoggedIn() {
    return FirebaseAuth.instance.currentUser != null;
  }

//-------------------------Update-----------------------------
  Future<void> updateUserName({
    required String userId,
    required String displayName,
  }) async {
    User? user = FirebaseAuth.instance.currentUser;
    if (user == null) {
      throw Exception('No user logged in.');
    }
    try {
      await user.updateProfile(displayName: displayName);
    } catch (e) {
      log("Error updating display name in Firebase Auth: $e");
      rethrow;
    }
  }

  Future<void> updateUserEmail({
    required String userId,
    required String email,
  }) async {
    User? user = FirebaseAuth.instance.currentUser;
    if (user == null) {
      throw Exception('No user logged in.');
    }
    try {
      await user.updateEmail(email);
    } catch (e) {
      log("Error updating display name in Firebase Auth: $e");
      rethrow;
    }
  }
}
