import 'package:google_sign_in/google_sign_in.dart';
import 'package:firebase_auth/firebase_auth.dart';

class AuthService {
  // Google Sign In
  signInWithGoogle() async {
    // begin interactive sign in process
    final GoogleSignInAccount? gUser = await GoogleSignIn().signIn();
    // obtain auth details from request
    final GoogleSignInAuthentication gAuth = await gUser!.authentication;
    // create a new credential for the user
    final credential = GoogleAuthProvider.credential(idToken: gAuth.idToken);
    // sign in the user
    return await FirebaseAuth.instance.signInWithCredential(credential);
  }
}
