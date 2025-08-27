import 'package:quizz/login/login.dart';
import 'package:quizz/topic/topic.dart';
import 'package:quizz/about/about.dart';
import 'package:quizz/home/home.dart';
import 'package:quizz/profile/profile.dart';

var appRoute = {
  '/': (context) => const HomeSceen(),
  '/login': (context) => const LoginScreen(),
  '/topic': (context) => const TopicScreen(),
  '/profile': (context) => const ProfileScreen(),
  '/about': (context) => const AboutScreen(),
};
