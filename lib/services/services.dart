import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';

class AuthService {
  final usertream = FirebaseAuth.instance.authStateChanges();
  final user = FirebaseAuth.instance.currentUser;

  Future<void> anonylogin() async {
    try {
      await FirebaseAuth.instance.signInAnonymously();
    } on FirebaseAuthException {}
  }

  Future<void> signout() async {
    try {
      await FirebaseAuth.instance.signOut();
    } on FirebaseAuthException {}
  }

  Future<void> googlesign() async {
    try {
      final googleuser = await GoogleSignIn().signIn();
      if (googleuser == null) return null;

      final googleAuth = await googleuser.authentication;
      final authCredential = GoogleAuthProvider.credential(
          idToken: googleAuth.idToken, accessToken: googleAuth.accessToken);
      await FirebaseAuth.instance.signInWithCredential(authCredential);
    } on FirebaseAuthException {}
  }
}
