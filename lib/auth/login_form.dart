import 'dart:developer'; // For log
import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart'; // Import Firebase Auth
import 'package:mental/models/demo_state.dart';
import 'package:mental/admin/admin_dashboard.dart';
import 'package:mental/navigation/shell.dart'; // Import the Shell

// NOTE: You must have a function named 'showMySnackBar' or equivalent 
// defined and imported, or replace it with a standard ScaffoldMessenger.of(context).showSnackBar.
// For this code, I will use a simple placeholder print for the log/snack bar
// since the utility is not provided.
void showMySnackBar(BuildContext context, String message, {Color? bgColor}) {
  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(
      content: Text(message),
      backgroundColor: bgColor ?? Colors.red,
      duration: const Duration(seconds: 2),
    ),
  );
}

class LoginForm extends StatefulWidget {
  // onSuccess is crucial for telling the AuthWrapper that login is complete
  final VoidCallback onSuccess;
  const LoginForm({super.key, required this.onSuccess});

  @override
  State<LoginForm> createState() => _LoginFormState();
}

class _LoginFormState extends State<LoginForm> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _emailRegex = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');
  final FirebaseAuth _firebaseAuth = FirebaseAuth.instance;

  static const String _adminEmail = "admin@gmail.com";
  static const String _adminPassword = "admin123";

  Future<void> _login() async {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    final String enteredEmail = _emailController.text.trim();
    final String enteredPassword = _passwordController.text.trim();

    // 1. Check for specific admin credentials (Local Check)
    if (enteredEmail == _adminEmail && enteredPassword == _adminPassword) {
      log("Admin Login Success: Navigating to Admin Dashboard");
      
      // In a real app, DemoState should be accessible via a Provider
      final DemoState appState = DemoState(); 
      
      // ADMIN LOGIN: Navigate to Admin Dashboard (Preserving original logic)
      if (mounted) {
        Navigator.of(context).pushReplacement(
          MaterialPageRoute(
            builder: (context) => AdminDashboard(state: appState),
          ),
        );
      }
      return;
    }
    
    // 2. Regular User Login (Firebase Check)
    try {
      UserCredential userCredentialobj = await _firebaseAuth
          .signInWithEmailAndPassword(
        email: enteredEmail,
        password: enteredPassword,
      );
      
      log("User Login Success: ${userCredentialobj.user?.email}");
      
      if (mounted) {
        // Notify AuthWrapper of success, which will handle navigation 
        // to Shell/ConsentGate as per the AuthWrapper's build method logic.
        widget.onSuccess(); 
        
        showMySnackBar(
          context,
          "Login successfully",
          bgColor: Colors.green,
        );
      }
    } on FirebaseAuthException catch (error) {
      log("Firebase Auth Error Code: ${error.code}");
      log("Firebase Auth Error Message: ${error.message}");
      
      if (mounted) {
        String errorMessage = error.message ?? "An unknown error occurred.";
        
        // Enhance user experience by simplifying common error messages
        if (error.code == 'user-not-found' || error.code == 'wrong-password') {
          errorMessage = "Invalid email or password.";
        }
        
        showMySnackBar(
          context,
          errorMessage,
          bgColor: Colors.red,
        );
      }
    }
  }
  
  // NOTE: I'm keeping the unused TextButton for "Forgot Password?" 
  // and removed the navigation to the non-existent SignupPage from the 
  // original 'player' code, as the UI didn't include a sign-up button.
  // If you need a sign-up button, you should add it to the build method.

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formKey,
      child: Card(
        elevation: 4,
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisSize: MainAxisSize.min, // Use minimum space in Column
            children: [
              // --- Email Field ---
              TextFormField(
                controller: _emailController,
                keyboardType: TextInputType.emailAddress,
                decoration: const InputDecoration(
                  labelText: 'Email',
                  prefixIcon: Icon(Icons.email_outlined),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter your email';
                  }
                  if (!_emailRegex.hasMatch(value)) {
                    return 'Please enter a valid email';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),
              
              // --- Password Field ---
              TextFormField(
                controller: _passwordController,
                obscureText: true,
                decoration: const InputDecoration(
                  labelText: 'Password',
                  prefixIcon: Icon(Icons.lock_outline),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter your password';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 24),
              
              // --- Login Button ---
              SizedBox(
                width: double.infinity,
                child: FilledButton(
                  onPressed: _login,
                  child: const Text('Login'),
                ),
              ),
              const SizedBox(height: 8),
              
              // --- Forgot Password Button ---
              TextButton(
                onPressed: () {
                  // TODO: Implement Forgot Password logic
                  log("Forgot Password clicked");
                },
                child: const Text('Forgot Password?'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}