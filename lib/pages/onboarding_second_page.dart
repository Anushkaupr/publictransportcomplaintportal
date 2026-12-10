
import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart';
import 'package:public_transport_complaint_portal_app/constant/app_colors.dart';
import 'package:public_transport_complaint_portal_app/widgets/onboarding_controls_widgets.dart';


import 'onboarding_third_page.dart';

class OnboardingSecondPage extends StatelessWidget {
  const OnboardingSecondPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(28, 20, 28, 32),
          child: Column(
            children: [
              Expanded(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      width: 220,
                      height: 220,
                      decoration: const BoxDecoration(
                        color: Colors.white,
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.assignment_turned_in_outlined,
                        size: 100,
                        color: AppColors.primaryBlue,
                      ),
                    ),

                    const SizedBox(height: 48),

                    const Text(
                      'Report Issues,\nTrack Progress',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.w800,
                        color: AppColors.darkNavy,
                      ),
                    ),

                    const SizedBox(height: 16),

                    const Text(
                      'Report problems like overcrowding, '
                      'overcharging, reckless driving and delays. '
                      'Stay updated on your complaint status '
                      'until it gets resolved.',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 16,
                        height: 1.5,
                        color: AppColors.bodyText,
                      ),
                    ),
                  ],
                ),
              ),

              OnboardingControlsWidget(
                currentIndex: 1,
                onNext: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) =>
                          const OnboardingThirdPage(),
                    ),
                  );
                },
                onSkip: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) =>
                          const OnboardingThirdPage(),
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
