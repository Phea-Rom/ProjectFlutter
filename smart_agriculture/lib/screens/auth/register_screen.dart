import 'package:flutter/material.dart';

import '../../core/constants/app_colors.dart';
import '../../widgets/custom_button.dart';
import '../../widgets/custom_textfield.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final TextEditingController nameController = TextEditingController();

  final TextEditingController emailController = TextEditingController();

  final TextEditingController phoneController = TextEditingController();

  final TextEditingController passwordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundColor,

      appBar: AppBar(title: const Text('Register')),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),

        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,

          children: [
            const SizedBox(height: 40),

            const Icon(
              Icons.agriculture,
              size: 100,
              color: AppColors.primaryColor,
            ),

            const SizedBox(height: 20),

            const Text(
              'Create Account 🌱',
              style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 30),

            // Name
            CustomTextField(
              controller: nameController,

              hintText: 'Full Name',

              prefixIcon: Icons.person,
            ),

            const SizedBox(height: 20),

            // Email
            CustomTextField(
              controller: emailController,

              hintText: 'Email',

              prefixIcon: Icons.email,
            ),

            const SizedBox(height: 20),

            // Phone
            CustomTextField(
              controller: phoneController,

              hintText: 'Phone Number',

              prefixIcon: Icons.phone,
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

            // Register Button
            CustomButton(
              text: 'Register',

              onPressed: () {
                debugPrint('Register Clicked');
              },
            ),
          ],
        ),
      ),
    );
  }
}
