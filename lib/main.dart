// main.dart

import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart'; // Import Firebase Core
import 'package:mental/auth/auth_page.dart';
import 'package:mental/onboarding/consent_gate.dart';
import 'package:mental/view/splash.dart'; // Assuming this is your SplashScreen import

// --- Main App Configuration with Firebase Initialization ---

void main() async {
  // Must be called before any other Flutter calls if you need to use platform channels
  // or initialize packages like Firebase.
  WidgetsFlutterBinding.ensureInitialized();
  
  // Initialize Firebase with your project options
  await Firebase.initializeApp(
    options: const FirebaseOptions(
      // NOTE: Replace with your actual Firebase project options
      apiKey: "AIzaSyDRppbLzlIalWQNYJKKXK9vPfK8WAO9lcU",
      appId: "1:219446877805:android:7f56c28f4fbc59c5982964",
      messagingSenderId: "219446877805",
      projectId: "manobal-b188e",
    ),
  );

  runApp(const MentalHealthApp());
}

class MentalHealthApp extends StatelessWidget {
  const MentalHealthApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Manobal',
      theme: ThemeData(
        colorScheme: const ColorScheme.light(
          primary: Color(0xFF388E3C),
          onPrimary: Colors.white,
          secondary: Color(0xFF81C784),
          onSecondary: Colors.black87,
          surface: Colors.white,
          onSurface: Colors.black87,
          surfaceContainerHighest: Color(0xFFE8F5E9),
        ),
        fontFamily: 'Montserrat',
        useMaterial3: true,
        cardTheme: CardTheme(
          color: Colors.white,
          elevation: 2,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
        ),
        filledButtonTheme: FilledButtonThemeData(
          style: FilledButton.styleFrom(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
            textStyle: const TextStyle(fontWeight: FontWeight.bold),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          ),
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
            textStyle: const TextStyle(fontWeight: FontWeight.bold),
          ),
        ),
        listTileTheme: const ListTileThemeData(
          contentPadding: EdgeInsets.symmetric(vertical: 8, horizontal: 16),
          minLeadingWidth: 24,
        ),
        inputDecorationTheme: InputDecorationTheme(
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide.none,
          ),
          filled: true,
          fillColor: const Color(0xFFE8F5E9),
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFFF0F4F8),
          elevation: 0,
          titleTextStyle: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: Colors.black87,
            fontFamily: 'Montserrat',
          ),
        ),
      ),
      home: const SplashScreen(), // Starts with the SplashScreen
    );
  }
}

class AuthWrapper extends StatefulWidget {
  const AuthWrapper({super.key});

  @override
  State<AuthWrapper> createState() => _AuthWrapperState();
}

class _AuthWrapperState extends State<AuthWrapper> {
  // In a real app, this should check the Firebase authentication state (e.g., FirebaseAuth.instance.currentUser != null)
  bool _isLoggedIn = false;

  void _loginSuccess() {
    setState(() {
      _isLoggedIn = true;
    });
  }

  void _logout() {
    // Also include Firebase sign-out logic here
    setState(() {
      _isLoggedIn = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoggedIn) {
      return ConsentGate(onLogout: _logout);
    } else {
      // AuthPage is where the user will log in/sign up using Firebase Auth
      return AuthPage(onLoginSuccess: _loginSuccess);
    }
  }
}