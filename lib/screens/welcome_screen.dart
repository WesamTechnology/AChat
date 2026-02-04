import 'package:flutter/material.dart';
import 'package:achat/screens/register_screen.dart';
import 'package:achat/screens/signin_screen.dart';

import '../widgets/my_button.dart';

class WelcomeScreen extends StatelessWidget {
  static const String screenRoute = 'welcome_screen';

  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Column(
              children: [
                CircleAvatar(
                  backgroundImage: AssetImage("images/chat.jpg"),
                  radius: 100,
                ),
              ],
            ),
            SizedBox(height: 30),
            MyButton(
              color: Colors.green[600]!,
              title: "Sign in",
              onPressed: () {
                Navigator.pushNamed(context, SigninScreen.screenRoute);
              },
            ),
            MyButton(
              color: Colors.indigo[900]!,
              title: "Register",
              onPressed: () {
                Navigator.pushNamed(context, RegisterScreen.screenRoute);
              },
            ),
          ],
        ),
      ),
    );
  }
}
