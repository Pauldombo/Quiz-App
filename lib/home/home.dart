import 'package:flutter/material.dart';
import 'package:quizz/login/login.dart';
import 'package:quizz/topic/topic.dart';
import 'package:quizz/services/services.dart';

class HomeSceen extends StatelessWidget {
  const HomeSceen({super.key});

  @override
  Widget build(BuildContext context) {
    return StreamBuilder(
        stream: AuthService().usertream,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Text('Loading');
          } else if (snapshot.hasError) {
            return const Text('Error');
          } else if (snapshot.hasData) {
            return const TopicScreen();
          } else {
            return const LoginScreen();
          }
        });
  }
}
