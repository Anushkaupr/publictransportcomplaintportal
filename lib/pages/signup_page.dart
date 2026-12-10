
import 'package:flutter/material.dart';

import 'package:public_transport_complaint_portal_app/models/signup_model.dart';
import 'package:public_transport_complaint_portal_app/pages/login_page.dart';
import 'package:public_transport_complaint_portal_app/pages/dashboard_page.dart';
import 'package:public_transport_complaint_portal_app/widgets/my_textformfield_widget.dart';

class SignupPage extends StatefulWidget {
  const SignupPage({super.key});

  @override
  State<SignupPage> createState() => _SignupPageState();
}

class _SignupPageState extends State<SignupPage> {
  final TextEditingController fullNameController =
      TextEditingController();

  final TextEditingController emailController =
      TextEditingController();

  final TextEditingController phoneController =
      TextEditingController();

  final TextEditingController passwordController =
      TextEditingController();

  final _globalKey = GlobalKey<FormState>();

  final gap = const SizedBox(height: 14);

  String selectedRole = "Passenger";

  bool agreedToTerms = false;

  void handleSignup() {
    if (!_globalKey.currentState!.validate()) return;

    if (!agreedToTerms) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            "Please agree to the Terms & Privacy Policy",
          ),
        ),
      );

      return;
    }

    final signupModel = SignupModel(
      role: selectedRole,
      fullName: fullNameController.text.trim(),
      email: emailController.text.trim(),
      phoneNumber: phoneController.text.trim(),
      password: passwordController.text.trim(),
    );

    final isSuccess = signupModel.register();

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
            "Please check your details. Enter a valid email, 10+ digit phone number and 6+ character password.",
          ),
        ),
      );
    }
  }

  @override
  void dispose() {
    fullNameController.dispose();
    emailController.dispose();
    phoneController.dispose();
    passwordController.dispose();

    super.dispose();
  }

  Widget _buildLogo() {
    return Center(
      child: Image.asset(
        'assets/images/logo.png',
        height: 100,
        fit: BoxFit.contain,
      ),
    );
  }

  Widget _buildRoleChip(String role) {
    final isSelected = selectedRole == role;

    return GestureDetector(
      onTap: () {
        setState(() {
          selectedRole = role;
        });
      },
      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: 12,
          vertical: 9,
        ),
        decoration: BoxDecoration(
          color: isSelected
              ? const Color(0xFF3981E5)
              : Colors.white,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(
            color: const Color(0xFF3981E5),
          ),
        ),
        child: Text(
          role,
          style: TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.bold,
            color: isSelected
                ? Colors.white
                : const Color(0xFF102B50),
          ),
        ),
      ),
    );
  }

  Widget _buildRegisterButton() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      child: SizedBox(
        width: double.infinity,
        height: 48,
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFF63A844),
            foregroundColor: Colors.black,
            elevation: 0,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10),
            ),
          ),
          onPressed: handleSignup,
          child: const Text(
            "Register",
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
                  vertical: 18,
                ),

                child: ConstrainedBox(
                  constraints: BoxConstraints(
                    minHeight: constraints.maxHeight - 36,
                  ),

                  child: IntrinsicHeight(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const SizedBox(height: 6),

                        _buildLogo(),

                        const SizedBox(height: 14),

                        const Padding(
                          padding: EdgeInsets.symmetric(
                            horizontal: 8,
                          ),
                          child: Column(
                            crossAxisAlignment:
                                CrossAxisAlignment.start,
                            children: [
                              Text(
                                "Join Transit Care",
                                style: TextStyle(
                                  fontSize: 28,
                                  fontWeight: FontWeight.w800,
                                  color: Color(0xFF7D6B6B),
                                ),
                              ),

                              SizedBox(height: 4),

                              Text(
                                "Report issues, track routes, and improve journeys.",
                                style: TextStyle(
                                  fontSize: 11.5,
                                  fontWeight: FontWeight.w700,
                                  color: Color(0xFF7D6B6B),
                                ),
                              ),
                            ],
                          ),
                        ),

                        const SizedBox(height: 18),

                        const Text(
                          "Register as:",
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        const SizedBox(height: 10),
                        
                        // Register garnu agadi user le aafno role choose garcha.
                        Row(
                          children: [
                            _buildRoleChip("Passenger"),

                            const SizedBox(width: 12),

                            _buildRoleChip(
                              "Transport Authority",
                            ),
                          ],
                        ),

                        const SizedBox(height: 20),

                        MyTextFormFieldWidget(
                          controller: fullNameController,
                          label: "Full Name",
                          hintText: "Enter your full name",
                          errorText:
                              "Please enter your full name",
                        ),

                        gap,

                        MyTextFormFieldWidget(
                          controller: emailController,
                          label: "Email Address",
                          hintText: "Enter your email address",
                          errorText:
                              "Please enter your email address",
                          keyboardType:
                              TextInputType.emailAddress,
                          validator: (value) {
                            if (value == null ||
                                value.trim().isEmpty) {
                              return "Please enter your email address";
                            }

                            if (!value.contains('@') ||
                                !value.contains('.')) {
                              return "Please enter a valid email address";
                            }

                            return null;
                          },
                        ),

                        gap,

                        MyTextFormFieldWidget(
                          controller: phoneController,
                          label: "Phone Number",
                          hintText: "Enter your phone number",
                          errorText:
                              "Please enter your phone number",
                          keyboardType: TextInputType.phone,
                          validator: (value) {
                            if (value == null ||
                                value.trim().isEmpty) {
                              return "Please enter your phone number";
                            }

                            if (!RegExp(r'^\d{10,}$')
                                .hasMatch(value.trim())) {
                              return "Enter at least 10 digits";
                            }

                            return null;
                          },
                        ),

                        gap,

                        MyTextFormFieldWidget(
                          controller: passwordController,
                          label: "Password",
                          hintText: "Create your password",
                          errorText:
                              "Please enter your password",
                          isObscure: true,
                          validator: (value) {
                            if (value == null ||
                                value.trim().isEmpty) {
                              return "Please enter your password";
                            }

                            if (value.length < 6) {
                              return "Password must be at least 6 characters";
                            }

                            return null;
                          },
                        ),

                        const SizedBox(height: 14),

                        Row(
                          children: [
                            SizedBox(
                              height: 24,
                              width: 24,
                              child: Checkbox(
                                value: agreedToTerms,
                                activeColor:
                                    const Color(0xFF63A844),
                                onChanged: (value) {
                                  setState(() {
                                    agreedToTerms =
                                        value ?? false;
                                  });
                                },
                              ),
                            ),

                            const SizedBox(width: 8),

                            const Expanded(
                              child: Text(
                                "By creating an account, I agree to Terms & Privacy Policy.",
                                style: TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w600,
                                  color: Colors.black87,
                                ),
                              ),
                            ),
                          ],
                        ),

                        const SizedBox(height: 20),

                        _buildRegisterButton(),

                        const SizedBox(height: 18),

                        Row(
                          mainAxisAlignment:
                              MainAxisAlignment.center,
                          children: [
                            const Text(
                              "Already have an account? ",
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
                                        const LoginPage(),
                                  ),
                                );
                              },
                              child: const Text(
                                "Login",
                                style: TextStyle(
                                  fontSize: 13,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.black,
                                ),
                              ),
                            ),
                          ],
                        ),

                        const SizedBox(height: 8),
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
