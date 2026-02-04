import 'package:flutter/material.dart';
import 'package:achat/screens/chat_screen.dart';

import '../widgets/my_button.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:modal_progress_hud_nsn/modal_progress_hud_nsn.dart';
import 'package:toastification/toastification.dart';

class SigninScreen extends StatefulWidget {
  static const String screenRoute = 'signin_screen';

  const SigninScreen({super.key});

  @override
  State<SigninScreen> createState() => _SigninScreenState();
}

class _SigninScreenState extends State<SigninScreen> {
  final _auth = FirebaseAuth.instance;

  late String email;

  late String password;

  bool showSpiner = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: ModalProgressHUD(
        inAsyncCall: showSpiner,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Column(
                children: [
                  Container(
                    child: CircleAvatar(
                      backgroundImage: AssetImage("images/chat.jpg"),
                      radius: 100,
                    ),
                  ),
                ],
              ),
              SizedBox(height: 50),
              TextField(
                keyboardType: TextInputType.emailAddress,
                textAlign: TextAlign.center,
                onChanged: (value) {
                  email = value;
                },
                decoration: InputDecoration(
                  hintText: "Enter your Email",
                  contentPadding: EdgeInsets.symmetric(
                    horizontal: 20,
                    vertical: 10,
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: Colors.indigo, width: 2),
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ),
              SizedBox(height: 20),
              TextField(
                obscureText: true,
                textAlign: TextAlign.center,
                onChanged: (value) {
                  password = value;
                },
                decoration: InputDecoration(
                  hintText: "Enter your Password",
                  contentPadding: EdgeInsets.symmetric(
                    horizontal: 20,
                    vertical: 10,
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: Colors.indigo, width: 2),
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ),
              SizedBox(height: 30),
              MyButton(
                color: Colors.green[600]!,
                title: "Sign in",
                onPressed: () async {
                  setState(() {
                    showSpiner = true;
                  });

                  try {
                    final user = await _auth.signInWithEmailAndPassword(
                      email: email,
                      password: password,
                    );
                    if (user != null) {
                      Navigator.pushNamed(context, ChatScreen.screenRoute);
                      setState(() {
                        showSpiner = false;
                      });
                    }
                    toastification.show(
                      style: ToastificationStyle.fillColored,
                      type: ToastificationType.success,
                      context: context,
                      // optional if you use ToastificationWrapper
                      title: Text(
                        'تم تسجيل دخولك بنجاح ',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      autoCloseDuration: const Duration(seconds: 3),
                      alignment: Alignment.bottomRight,
                    );
                  } catch (e) {
                    setState(() {
                      showSpiner = false;
                    });
                    print(e);
                    toastification.show(
                      style: ToastificationStyle.fillColored,
                      type: ToastificationType.error,
                      context: context,
                      // optional if you use ToastificationWrapper
                      title: Text(
                        '! المستخدم غير موجود',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      autoCloseDuration: const Duration(seconds: 3),
                      alignment: Alignment.bottomRight,
                    );
                  }
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
