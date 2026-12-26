import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import 'package:google_sign_in/google_sign_in.dart';

/// Login, sign up, Google and log out.
/// Every method returns true on success. If it fails, errorKey holds
/// the translation key of the message to show.
class UserProvider extends ChangeNotifier {
  bool isLoading = false;
  String? errorKey;
  bool _googleReady = false;

  User? get user => FirebaseAuth.instance.currentUser;

  Future<bool> login(String email, String password) {
    return _run(() async {
      await FirebaseAuth.instance.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
    });
  }

  Future<bool> signUp(String name, String email, String password) {
    return _run(() async {
      final result = await FirebaseAuth.instance.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );
      await result.user?.updateDisplayName(name);
    });
  }

  Future<bool> signInWithGoogle() {
    return _run(() async {
      // Chrome uses a Firebase popup window.
      if (kIsWeb) {
        await FirebaseAuth.instance.signInWithPopup(GoogleAuthProvider());
        return;
      }
      // Android uses the google_sign_in package.
      if (!_googleReady) {
        await GoogleSignIn.instance.initialize();
        _googleReady = true;
      }
      final account = await GoogleSignIn.instance.authenticate();
      final credential = GoogleAuthProvider.credential(
        idToken: account.authentication.idToken,
      );
      await FirebaseAuth.instance.signInWithCredential(credential);
    });
  }

  Future<void> logout() async {
    if (_googleReady) await GoogleSignIn.instance.signOut();
    await FirebaseAuth.instance.signOut();
    notifyListeners();
  }

  Future<bool> _run(Future<void> Function() action) async {
    if (isLoading) return false; // ignore double taps
    isLoading = true;
    errorKey = null;
    notifyListeners();

    var success = false;
    try {
      await action();
      success = true;
    } on FirebaseAuthException catch (e) {
      errorKey = _messageFor(e.code);
    } on GoogleSignInException catch (e) {
      // Closing the Google window is not an error.
      if (e.code != GoogleSignInExceptionCode.canceled) {
        errorKey = 'error_google';
      }
    } catch (e) {
      errorKey = 'error_general';
    }

    isLoading = false;
    notifyListeners();
    return success;
  }

  String _messageFor(String code) {
    switch (code) {
      case 'invalid-credential':
      case 'wrong-password':
      case 'user-not-found':
        return 'error_wrong_login';
      case 'email-already-in-use':
        return 'error_email_used';
      case 'weak-password':
        return 'error_weak_password';
      case 'invalid-email':
        return 'error_invalid_email';
      case 'network-request-failed':
        return 'error_network';
      default:
        return 'error_general';
    }
  }
}
