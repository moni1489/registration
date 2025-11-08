import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:registration/screens/account_screen.dart';
import 'package:registration/screens/home_screen.dart';
import 'package:registration/screens/login_screen.dart';
import 'package:registration/screens/reset_password_screen.dart';
import 'package:registration/screens/signup_screen.dart';
import 'package:registration/screens/verify_email_screen.dart';
import 'package:registration/services/firebase_stream.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Registration App',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.deepPurple,
          brightness: Brightness.light,
        ),
        useMaterial3: true,
      ),
      initialRoute: '/',
      routes: {
        '/': (context) => const FirebaseStream(),
        '/home': (context) => const HomeScreen(),
        '/account': (context) => const AccountScreen(),
        '/login': (context) => const LoginScreen(),
        '/signup': (context) => const SignUpScreen(),
        '/reset_password': (context) => const ResetPasswordScreen(),
        '/verify_email': (context) => const VerifyEmailScreen(),
      },
    );
  }
}
