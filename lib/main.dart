import 'package:flutter/material.dart';
import 'package:achat/screens/chat_screen.dart';
import 'package:achat/screens/register_screen.dart';
import 'package:achat/screens/signin_screen.dart';
import 'package:achat/screens/welcome_screen.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_auth/firebase_auth.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  final _auth = FirebaseAuth.instance;

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'AChat',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      //home: ChatScreen(),
      initialRoute:_auth.currentUser != null ? ChatScreen.screenRoute : WelcomeScreen.screenRoute,
      routes: {
        WelcomeScreen.screenRoute : (context) => WelcomeScreen(),
        SigninScreen.screenRoute: (context) => SigninScreen(),
        RegisterScreen.screenRoute : (context) => RegisterScreen(),
        ChatScreen.screenRoute : (context) => ChatScreen(),
      },
    );
  }
}