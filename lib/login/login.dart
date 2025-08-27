import 'dart:ffi';

import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:quizz/services/services.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Login '),
      ),
      body: Container(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            const FlutterLogo(
              size: 150,
            ),
            Flexible(
                child: LoginButton(
                    LoginMethod: AuthService().anonylogin,
                    text: 'continue as a guest',
                    color: Colors.deepPurpleAccent,
                    icon: FontAwesomeIcons.userNinja)),
            LoginButton(
                LoginMethod: AuthService().googlesign,
                text: 'Sign in with Google',
                color: Colors.blue,
                icon: FontAwesomeIcons.google)
          ],
        ),
      ),
    );
  }
}

class LoginButton extends StatelessWidget {
  final Color color;
  final String text;
  final Function LoginMethod;
  final IconData icon;
  const LoginButton(
      {super.key,
      required this.LoginMethod,
      required this.text,
      required this.color,
      required this.icon});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 20),
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: ElevatedButton.icon(
          onPressed: () => LoginMethod(),
          label: const Text('Login'),
          icon: Icon(
            icon,
            color: Colors.white,
            size: 20,
          ),
          style: TextButton.styleFrom(
            padding: const EdgeInsets.all(29),
            backgroundColor: color,
          ),
        ),
      ),
    );
  }
}
