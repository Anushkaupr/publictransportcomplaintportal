import 'package:flutter/material.dart';

import '../models/login_model.dart';
import '../widgets/my_textformfield_widget.dart';
import 'bottom_page/dashboard_page.dart';
import 'signup_page.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final _globalKey = GlobalKey<FormState>();

  void _showSuccessSnackBar(String message) {
    final messenger = ScaffoldMessenger.of(context);
    messenger.hideCurrentSnackBar();
    messenger.showSnackBar(
      SnackBar(
        content: Text(
          message,
          style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.w600,
          ),
        ),
        backgroundColor: const Color(0xFF2E7D32),
        behavior: SnackBarBehavior.floating,
        duration: const Duration(milliseconds: 1100),
      ),
    );
  }

  Future<void> handleLogin() async {
    if (!_globalKey.currentState!.validate()) return;

    final loginModel = LoginModel(
      usernameOrEmail: emailController.text.trim(),
      password: passwordController.text.trim(),
    );

    final isSuccess = loginModel.authenticate();

    if (isSuccess) {
      _showSuccessSnackBar('Login successful! Redirecting to dashboard...');
      await Future.delayed(const Duration(milliseconds: 700));
      if (!mounted) return;
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) => const DashboardPage(),
        ),
      );
    } else {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'Invalid credentials. Password must be 6+ characters.',
          ),
          backgroundColor: Color(0xFFC62828),
          behavior: SnackBarBehavior.floating,
        ),
      );
    }
  }

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _AuthBackground(
        child: SafeArea(
          child: Form(
            key: _globalKey,
            autovalidateMode: AutovalidateMode.onUserInteraction,
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(
                horizontal: 28,
                vertical: 24,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 12),
                  Center(
                    child: Image.asset(
                      'assets/images/logo.png',
                      height: 110,
                      fit: BoxFit.contain,
                    ),
                  ),
                  const SizedBox(height: 28),
                  const Text(
                    'Welcome back to\nTransit Care',
                    style: TextStyle(
                      fontSize: 30,
                      fontWeight: FontWeight.w800,
                      height: 1.15,
                      color: Color(0xFF102B50),
                    ),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'Empowering safer, smarter public journeys.',
                    style: TextStyle(
                      fontSize: 14,
                      color: Color(0xFF526A80),
                    ),
                  ),
                  const SizedBox(height: 30),
                  MyTextFormFieldWidget(
                    controller: emailController,
                    label: 'Username or Email',
                    hintText: 'Enter your username or email',
                    errorText: 'Please enter username or email',
                    keyboardType: TextInputType.emailAddress,
                  ),
                  const SizedBox(height: 16),
                  MyTextFormFieldWidget(
                    controller: passwordController,
                    label: 'Password',
                    hintText: 'Enter your password',
                    errorText: 'Please enter password',
                    isObscure: true,
                  ),
                  const SizedBox(height: 26),
                  SizedBox(
                    width: double.infinity,
                    height: 50,
                    child: ElevatedButton(
                      onPressed: handleLogin,
                      child: const Text('Login'),
                    ),
                  ),
                  const SizedBox(height: 20),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Text("Don't have an account? "),
                      TextButton(
                        onPressed: () {
                          Navigator.pushReplacement(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const SignupPage(),
                            ),
                          );
                        },
                        child: const Text(
                          'Sign Up',
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _AuthBackground extends StatelessWidget {
  final Widget child;

  const _AuthBackground({required this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: double.infinity,
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            Color(0xFFDDF4FF),
            Color(0xFFEAF4FF),
            Color(0xFFEAF4FF),
          ],
        ),
      ),
      child: Stack(
        children: [
          Positioned(
            top: -65,
            right: -55,
            child: _circle(
              190,
              const Color(0xFF3981E5).withValues(alpha: 0.09),
            ),
          ),
          Positioned(
            bottom: 50,
            left: -80,
            child: _circle(
              210,
              const Color(0xFF19B5A5).withValues(alpha: 0.09),
            ),
          ),
          child,
        ],
      ),
    );
  }

  Widget _circle(double size, Color color) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: color,
        shape: BoxShape.circle,
      ),
    );
  }
}