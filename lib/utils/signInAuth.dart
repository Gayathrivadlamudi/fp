import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:np/views/homeScreen.dart';
class AutheSignIn extends GetxController {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final GoogleSignIn googleSignIn = GoogleSignIn.instance;

  // signUp
  Future<void> onSignUp(String email,
      String password,
      BuildContext context,) async {
    try {
      //create user in firebase
      UserCredential userCredential = await _auth
          .createUserWithEmailAndPassword(
          email: email.trim(), password: password.trim());
      //user is now created
      User? user = userCredential.user;
      if (user != null) {
        await user.sendEmailVerification();

        // 3️⃣ Get ID Token (JWT)
        String? idToken = await user.getIdToken();


        debugPrint("Firebase UID: ${user.uid}");
        debugPrint("ID Token: $idToken");
        Get.snackbar(
          "Success",
          "Account created successfully",
          snackPosition: SnackPosition.BOTTOM,
        );
      }
    }
    on FirebaseAuthException catch (e) {
      String message = "Signup failed";

      if (e.code == 'email-already-in-use') {
        message = "Email already registered";
      } else if (e.code == 'weak-password') {
        message = "Password is too weak";
      } else if (e.code == 'invalid-email') {
        message = "Invalid email address";
      }

      Get.snackbar(
        "Error",
        message,
        snackPosition: SnackPosition.BOTTOM,
      );
    } catch (e) {
      Get.snackbar(
        "Error",
        "Something went wrong",
        snackPosition: SnackPosition.BOTTOM,
      );
    }
  }


  Future<void> googleMailOauthSignIn(context) async {
    try {
      await googleSignIn.initialize();
      await googleSignIn.signOut();

      final GoogleSignInAccount account = await googleSignIn.authenticate();

      if (account.email.isNotEmpty) {
        onEmailLogin(account.email, context);
      } else {
        await googleSignIn.signOut();
      }
    } on GoogleSignInException {

    } catch (_) {

    }
  }

  void onEmailLogin(String email, BuildContext context) async {
    if (email.endsWith("@gmail.com")) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const HomeScreen()),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Use official email")),
      );
    }
  }
}