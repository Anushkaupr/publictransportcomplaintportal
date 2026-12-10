
import 'package:flutter/material.dart';

import 'package:public_transport_complaint_portal_app/models/login_model.dart';
import 'package:public_transport_complaint_portal_app/pages/signup_page.dart';
import 'package:public_transport_complaint_portal_app/pages/dashboard_page.dart';
import 'package:public_transport_complaint_portal_app/widgets/my_textformfield_widget.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final TextEditingController emailController =
      TextEditingController();

  final TextEditingController passwordController =
      TextEditingController();

  final _globalKey = GlobalKey<FormState>();

  final gap = const SizedBox(height: 18);

  void handleLogin() {
    // Sabai field bhariyeko cha ki chaina bhanera check garcha.
    if (!_globalKey.currentState!.validate()) return;

    final loginModel = LoginModel(
      usernameOrEmail: emailController.text.trim(),
      password: passwordController.text.trim(),
    );

    // Login details sahi cha ki chaina model bata check garcha.
    final isSuccess = loginModel.authenticate();

    if (isSuccess) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) => const DashboardPage(),
        ),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            "Invalid credentials. Password must be 6+ characters.",
          ),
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

  // App ko logo screen ko bich ma dekhauna yo method banayeko ho.
  Widget _buildLogo() {
    return Center(
      child: Image.asset(
        'assets/images/logo.png',
        height: 110,
        fit: BoxFit.contain,
      ),
    );
  }

  Widget _buildLoginButton() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      child: SizedBox(
        width: double.infinity,
        height: 48,
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFF2F80ED),
            foregroundColor: Colors.black,
            elevation: 0,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10),
            ),
          ),
          onPressed: handleLogin,
          child: const Text(
            "Login",
            style: TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFC4D4F0),

      body: SafeArea(
        child: Form(
          key: _globalKey,
          child: LayoutBuilder(
            builder: (context, constraints) {
              return SingleChildScrollView(
                padding: const EdgeInsets.symmetric(
                  horizontal: 28,
                  vertical: 24,
                ),

                child: ConstrainedBox(
                  constraints: BoxConstraints(
                    minHeight: constraints.maxHeight - 48,
                  ),

                  child: IntrinsicHeight(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const SizedBox(height: 12),

                        _buildLogo(),

                        const SizedBox(height: 24),

                        const Padding(
                          padding: EdgeInsets.symmetric(
                            horizontal: 8,
                          ),
                          child: Column(
                            crossAxisAlignment:
                                CrossAxisAlignment.start,
                            children: [
                              Text(
                                "Welcome back to\nTransit Care",
                                style: TextStyle(
                                  fontSize: 30,
                                  fontWeight: FontWeight.w800,
                                  color: Color(0xFF7D6B6B),
                                  height: 1.15,
                                ),
                              ),

                              SizedBox(height: 6),

                              Text(
                                "Empowering safer, smarter public journeys.",
                                style: TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w700,
                                  color: Color(0xFF7D6B6B),
                                ),
                              ),
                            ],
                          ),
                        ),

                        const SizedBox(height: 36),

                        MyTextFormFieldWidget(
                          controller: emailController,
                          label: "Username or Email",
                          hintText: "Enter your username or email",
                          errorText:
                              "Please enter username or email",
                          keyboardType:
                              TextInputType.emailAddress,
                        ),

                        gap,

                        MyTextFormFieldWidget(
                          controller: passwordController,
                          label: "Password",
                          hintText: "Enter your password",
                          errorText: "Please enter password",
                          isObscure: true,
                        ),

                        const SizedBox(height: 12),

                        GestureDetector(
                          onTap: () {},
                          child: const Text(
                            "Forgot password?",
                            style: TextStyle(
                              color: Color(0xFF4A3AFF),
                              fontSize: 14,
                            ),
                          ),
                        ),

                        const SizedBox(height: 28),

                        _buildLoginButton(),

                        const SizedBox(height: 24),

                        Row(
                          mainAxisAlignment:
                              MainAxisAlignment.center,
                          children: [
                            const Text(
                              "Don't have an account? ",
                              style: TextStyle(
                                fontSize: 13,
                                color: Colors.black87,
                              ),
                            ),

                            GestureDetector(
                              onTap: () {
                                Navigator.pushReplacement(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) =>
                                        const SignupPage(),
                                  ),
                                );
                              },
                              child: const Text(
                                "Sign Up",
                                style: TextStyle(
                                  fontSize: 13,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.black,
                                ),
                              ),
                            ),
                          ],
                        ),

                        const SizedBox(height: 12),
                      ],
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}
