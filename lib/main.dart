import 'package:flutter/material.dart';
import 'signup_screen.dart';
import 'signin_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Modern Sign In/Sign Up',
      theme: ThemeData(
        useMaterial3: true,
        fontFamily: 'Montserrat', // Font style
      ),
      home: const SignInScreen(),
    );
  }
}
