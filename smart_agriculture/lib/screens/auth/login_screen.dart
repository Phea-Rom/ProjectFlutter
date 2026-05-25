import 'package:flutter/material.dart';

import '../../core/constants/app_colors.dart';
import '../../widgets/custom_button.dart';
import '../../widgets/custom_textfield.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController emailController = TextEditingController();

  final TextEditingController passwordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundColor,

      appBar: AppBar(title: const Text('Login')),

      body: Padding(
        padding: const EdgeInsets.all(20),

        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,

          children: [
            const Icon(
              Icons.agriculture,
              size: 100,
              color: AppColors.primaryColor,
            ),

            const SizedBox(height: 20),

            const Text(
              'Welcome Back 🌱',
              style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 30),

            // Email
            CustomTextField(
              controller: emailController,

              hintText: 'Email',

              prefixIcon: Icons.email,
            ),

            const SizedBox(height: 20),

            // Password
            CustomTextField(
              controller: passwordController,

              hintText: 'Password',

              prefixIcon: Icons.lock,

              obscureText: true,
            ),

            const SizedBox(height: 30),

            // Login Button
            CustomButton(
              text: 'Login',

              onPressed: () {
                debugPrint('Login Clicked');
              },
            ),
          ],
        ),
      ),
    );
  }
}
