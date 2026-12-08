import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_ui_auth/firebase_ui_auth.dart' as ui;
//import 'package:firebase_ui_oauth_google/firebase_ui_oauth_google.dart';
import 'package:flutter/material.dart';
import '../views/homeScreen.dart';

class AuthGate extends StatelessWidget {
  final FirebaseAuth _auth=FirebaseAuth.instance;
  @override
  Widget build(BuildContext context) {
    return StreamBuilder<User?>(
      stream: _auth.authStateChanges(),
      builder: (context, snapshot) {
        if (!snapshot.hasData) {
          return ui.SignInScreen(
            providers: [
             // GoogleProvider( clientId: "551567677769-1af69tef11q0gf4vcptjkovgj31mmddk.apps.googleusercontent.com",),
            ],
          );
        }

        return const HomeScreen();
      },
    );
  }
}