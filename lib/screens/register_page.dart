import 'package:flutter/material.dart';
import 'package:test/auth_repo.dart';
import 'package:test/screens/sign_page.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class RegisterPage extends StatefulWidget {
  static String id = 'register_page';
  const RegisterPage({Key? key}) : super(key: key);

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  String? email, password, username;
  bool isRegistered = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blue,
      appBar: AppBar(title: const Text("Register")),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Register Page',
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 10),
              Text(
                'Register now',
                style: TextStyle(fontSize: 16, color: Colors.grey[700]),
              ),
              const SizedBox(height: 30),
              costomTextFaild(
                texthint: 'Username',
                onChange: (value) {
                  username = value;
                },
              ),
              const SizedBox(height: 20),
              costomTextFaild(
                texthint: 'Email',
                onChange: (value) {
                  email = value;
                },
              ),
              const SizedBox(height: 20),
              costomTextFaild(
                obText: true,
                texthint: 'Password',
                onChange: (value) {
                  password = value;
                },
              ),
              const SizedBox(height: 30),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () async {
                    if (email != null && password != null && username != null) {
                      try {
                        final user = await AuthRepo().register(
                          email: email!,
                          password: password!,
                        );

                        await FirebaseFirestore.instance
                            .collection('users')
                            .doc(user!.uid)
                            .set({
                              'email': email,
                              'username': username,
                              'createdAt': Timestamp.now(),
                            });

                        setState(() {
                          isRegistered = true;
                        });

                        Navigator.pushNamed(context, SignInPage.id);
                      } catch (error) {
                        if (error.toString().contains('email-already-in-use')) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text(
                                'الإيميل مستخدم بالفعل، حاول تسجيل الدخول',
                              ),
                            ),
                          );
                        } else {
                          print("Registration error: $error");
                        }
                      }
                    }
                  },
                  child: const Text('Register'),
                ),
              ),
              const SizedBox(height: 10),
              Center(
                child: TextButton(
                  onPressed: () {
                    Navigator.pushNamed(context, SignInPage.id);
                  },
                  child: const Text('Already have an account? Sign in'),
                ),
              ),
              const SizedBox(height: 20),
              if (isRegistered)
                Text(
                  'تم تسجيل المستخدم وحفظه في قاعدة البيانات بنجاح!',
                  style: const TextStyle(color: Colors.white, fontSize: 16),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

class costomTextFaild extends StatelessWidget {
  final String texthint;
  final Function(String)? onChange;
  final String? Function(String?)? validator;
  final bool obText;

  const costomTextFaild({
    super.key,
    required this.texthint,
    this.onChange,
    this.validator,
    this.obText = false,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      obscureText: obText,
      validator: validator,
      onChanged: onChange,
      decoration: InputDecoration(
        hintText: texthint,
        hintStyle: const TextStyle(color: Colors.white),
        enabledBorder: const OutlineInputBorder(
          borderSide: BorderSide(color: Colors.white),
        ),
        focusedBorder: const OutlineInputBorder(
          borderSide: BorderSide(color: Colors.white),
        ),
        errorBorder: const OutlineInputBorder(
          borderSide: BorderSide(color: Colors.red),
        ),
        focusedErrorBorder: const OutlineInputBorder(
          borderSide: BorderSide(color: Colors.red, width: 2),
        ),
      ),
      style: const TextStyle(color: Colors.white),
    );
  }
}
