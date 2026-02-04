import 'package:flutter/material.dart';
import 'package:achat/screens/chat_screen.dart';

import '../widgets/my_button.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:modal_progress_hud_nsn/modal_progress_hud_nsn.dart';
import 'package:toastification/toastification.dart';

class RegisterScreen extends StatefulWidget {
  static const String screenRoute = 'register_screen';

  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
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
                color: Colors.indigo[900]!,
                title: "Register",
                onPressed: () async {
                  setState(() {
                    showSpiner = true;
                  });

                  try {
                    final newUser = await _auth.createUserWithEmailAndPassword(
                      email: email,
                      password: password,
                    );
                    Navigator.pushNamed(context, ChatScreen.screenRoute);
                    setState(() {
                      showSpiner = false;
                    });
                    toastification.show(
                      style: ToastificationStyle.fillColored,
                      type: ToastificationType.success,
                      context: context,
                      // optional if you use ToastificationWrapper
                      title: Text(
                        'تم أنشاء حسابك بنجاح ',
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
                        '! هاذا المستخدم موجود او تم ادخاله بطريقه خاطئة',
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
