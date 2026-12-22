
import 'package:flutter/material.dart';
import 'package:myapp/Widgets/my_button.dart';
import 'package:myapp/pages/auth/login.dart';
import 'package:myapp/Widgets/snack_bar.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  bool obscure = true;
  bool isLoading = false;

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  Future<void> _signUp() async {
    final email = emailController.text.trim();
    final password = passwordController.text;

    // Validate email and password
    if (email.isEmpty ||
        !email.contains("@") ||
        password.length < 6) {
      showSnackBar(
        context,
        "Please enter a valid email and password (min 6 characters)",
      );
      return;
    }

    // Start loading
    setState(() {
      isLoading = true;
    });

    try {
      // Supabase signup
      await Supabase.instance.client.auth.signUp(
        email: email,
        password: password,
      );

      if (!mounted) return;

      showSnackBar(
        context,
        "Sign up successful! Login with your account",
      );

      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (_) => LoginScreen(),
        ),
      );
    } catch (error) {
      if (!mounted) return;

      final message = error is AuthException
          ? error.message
          : "An unexpected error occurred";

      showSnackBar(context, "Sign up failed: $message");
    } finally {
      // Stop loading
      if (mounted) {
        setState(() {
          isLoading = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(15),
          child: Column(
            children: [
              Image.asset(
                "images/6343825.jpg",
                width: double.maxFinite,
                height: 300,
                fit: BoxFit.cover,
              ),

              const SizedBox(height: 20),

              // Email field
              TextField(
                controller: emailController,
                keyboardType: TextInputType.emailAddress,
                decoration: const InputDecoration(
                  labelText: "Email",
                  border: OutlineInputBorder(),
                ),
              ),

              const SizedBox(height: 20),

              // Password field
              TextField(
                controller: passwordController,
                obscureText: obscure,
                decoration: InputDecoration(
                  labelText: "Password",
                  border: const OutlineInputBorder(),
                  suffixIcon: IconButton(
                    onPressed: () {
                      setState(() {
                        obscure = !obscure;
                      });
                    },
                    icon: Icon(
                      obscure
                          ? Icons.visibility_off
                          : Icons.visibility,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 20),

              // Signup button with loading indicator
              SizedBox(
                width: double.infinity,
                child: MyButton(
                  onTap: _signUp,
                  buttontext: "Sign Up",
                  isLoading: isLoading,
                ),
              ),

              const SizedBox(height: 20),

              // Login navigation
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text(
                    "Already have an account?",
                    style: TextStyle(fontSize: 18),
                  ),

                  GestureDetector(
                    onTap: () {
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(
                          builder: (_) => LoginScreen(),
                        ),
                      );
                    },
                    child: const Text(
                      "Login Here",
                      style: TextStyle(
                        fontSize: 18,
                        color: Colors.blue,
                        letterSpacing: -1,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
