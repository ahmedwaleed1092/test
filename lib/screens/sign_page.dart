import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:test/auth_repo.dart';
import 'package:test/data/shered_prefs/shared_pref.dart';
import 'package:test/screens/register_page.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class SignInPage extends StatelessWidget {
  static String id = 'sign_in_page';
  SignInPage({Key? key}) : super(key: key);
  String? email, password;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blue,
      appBar: AppBar(title: Text("Sign In")),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Sign In',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 10),
            Text(
              'Welcome back! Please login to continue.',
              style: TextStyle(fontSize: 16, color: Colors.grey[700]),
            ),
            SizedBox(height: 30),
            costomTextFaild(
              texthint: 'email',
              onChange: (value) {
                email = value;
              },
            ),
            SizedBox(height: 20),
            costomTextFaild(
              obText: true,
              texthint: 'password',
              onChange: (value) {
                password = value;
              },
            ),
            SizedBox(height: 30),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  // AuthRepo()
                  //     .signIn(email: email!, password: password!)
                  //     .then((user) {
                  //       FirebaseFirestore.instance
                  //           .collection('users')
                  //           .doc(user!.uid)
                  //           .update({'lastLogin': Timestamp.now()});
                  //       Navigator.pushNamed(context, RegisterPage.id);
                  //     })
                  //     .catchError((error) {
                  //       print("Sign in error: $error");
                  //     });
                  log(
                    'Email: ${email!}, Password: ${password!}  token ${SharedPref().getToken()}',
                  );
                  SharedPref().saveData('email', email!);
                },
                child: Text('Sign In'),
              ),
            ),
            SizedBox(height: 10),
            Center(
              child: TextButton(
                onPressed: () {
                  Navigator.pushNamed(context, RegisterPage.id);
                },
                child: Text("Don't have an account? Register now"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
