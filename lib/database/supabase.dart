// import 'package:google_sign_in/google_sign_in.dart';
// import 'package:supabase_flutter/supabase_flutter.dart';
//
// const supabaseUrl = 'https://dgjcijvmczxygkazwzva.supabase.co';
// const supabaseKey = 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6ImRnamNpanZtY3p4eWdrYXp3enZhIiwicm9sZSI6ImFub24iLCJpYXQiOjE3NDA5NzY4MTAsImV4cCI6MjA1NjU1MjgxMH0._5d8wOWbQsaxMZ61wno7fzk9GPjv6sRNIlIE2Tt5hDg';
//
//
// final supabase = Supabase.instance.client;
//
// Future<bool> signInWithGoogle() async {
//   try {
//     final GoogleSignInAccount? googleUser = await GoogleSignIn().signIn();
//
//     if (googleUser == null) {
//       //print('User canceled Google Sign-In');
//       return false;
//     }
//
//     final GoogleSignInAuthentication googleAuth = await googleUser.authentication;
//
//     // final response = await supabase.auth.signInWithIdToken(
//     //   provider: OAuthProvider.google,
//     //   idToken: googleAuth.idToken!,
//     //   accessToken: googleAuth.accessToken!,
//     // );
//
//     //print('User signed in: ${response.user!.email}');
//     return true;
//   } catch (e) {
//     //print('Google Sign-In Error: $e');
//     return false;
//   }
// }
