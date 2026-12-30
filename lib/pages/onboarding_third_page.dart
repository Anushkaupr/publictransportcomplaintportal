import 'package:flutter/material.dart';

import '../constant/app_colors.dart';

import 'signup_page.dart';
import 'login_page.dart';

class OnboardingThirdPage extends StatelessWidget {
  const OnboardingThirdPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,

        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              AppColors.lightBlue,
              Color(0xFFB8DDF5),
              AppColors.background,
            ],
          ),
        ),

        child: SafeArea(
          child: Stack(
            children: [
              // Top-right circle
              Positioned(
                top: -60,
                right: -50,
                child: _decorationCircle(
                  200,
                  AppColors.primaryBlue.withOpacity(0.10),
                ),
              ),

              // Bottom-left circle
              Positioned(
                bottom: 100,
                left: -70,
                child: _decorationCircle(
                  220,
                  AppColors.teal.withOpacity(0.10),
                ),
              ),

              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 28,
                  vertical: 20,
                ),

                child: Column(
                  children: [
                    const Spacer(flex: 2),

                    // App logo
                    Container(
                      width: 155,
                      height: 155,
                      padding: const EdgeInsets.all(15),

                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.88),
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: AppColors.teal,
                          width: 2.5,
                        ),

                        boxShadow: [
                          BoxShadow(
                            color: Colors.blue.withOpacity(0.12),
                            blurRadius: 20,
                            offset: const Offset(0, 8),
                          ),
                        ],
                      ),

                      child: Image.asset(
                        'assets/images/logo.png',
                        fit: BoxFit.contain,
                      ),
                    ),

                    const SizedBox(height: 38),

                    // App heading
                    const Text(
                      'Your Voice for\nBetter Public Transport',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 30,
                        fontWeight: FontWeight.w900,
                        height: 1.2,
                        color: AppColors.darkNavy,
                      ),
                    ),

                    const SizedBox(height: 16),

                    const Text(
                      'Report. Track. Improve.',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.w600,
                        color: AppColors.bodyText,
                      ),
                    ),

                    const Spacer(flex: 2),

                    // Register section
                    const Align(
                      alignment: Alignment.centerLeft,
                      child: Padding(
                        padding: EdgeInsets.only(left: 10),
                        child: Text(
                          "Don't have an account?",
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: AppColors.darkNavy,
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(height: 10),

                    SizedBox(
                      width: double.infinity,
                      height: 52,

                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF35B95A),
                          foregroundColor: Colors.white,
                        ),

                        onPressed: () {
                          Navigator.pushReplacement(
                            context,
                            MaterialPageRoute(
                              builder: (context) =>
                                  const SignupPage(),
                            ),
                          );
                        },

                        child: const Text('Register'),
                      ),
                    ),

                    const SizedBox(height: 26),

                    // Login section
                    const Align(
                      alignment: Alignment.centerLeft,
                      child: Padding(
                        padding: EdgeInsets.only(left: 10),
                        child: Text(
                          'Already have an account?',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: AppColors.darkNavy,
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(height: 10),

                    SizedBox(
                      width: double.infinity,
                      height: 52,

                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color.fromARGB(255, 88, 120, 200),
                          foregroundColor: Colors.white,
                        ),
                        onPressed: () {
                          Navigator.pushReplacement(
                            context,
                            MaterialPageRoute(
                              builder: (context) =>
                                  const LoginPage(),
                            ),
                          );
                        },

                        child: const Text('Login'),
                      ),
                    ),

                    const Spacer(),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _decorationCircle(double size, Color color) {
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