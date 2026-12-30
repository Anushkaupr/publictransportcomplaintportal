
import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart';
import 'package:public_transport_complaint_portal_app/pages/bottom_page/dashboard_page.dart';
import 'package:public_transport_complaint_portal_app/pages/login_page.dart';
import 'package:public_transport_complaint_portal_app/pages/onboarding_first_page.dart';
import 'package:public_transport_complaint_portal_app/pages/signup_page.dart';
import 'package:public_transport_complaint_portal_app/theme/theme_data.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: getApplicationTheme(),
      home: const OnboardingFirstPage(), 
    );
  }
}