import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
class AutheSignIn extends GetxController{
    final FirebaseAuth _auth=FirebaseAuth.instance;
    // signUp
    Future<void> onSignUp(
        String email,
        String password,
        BuildContext context,
        )async{
      try{
        //create user in firebase
          UserCredential userCredential=await _auth.createUserWithEmailAndPassword(email: email.trim(), password: password.trim());
          //user is now created
          User? user = userCredential.user;
          if(user!=null){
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
}