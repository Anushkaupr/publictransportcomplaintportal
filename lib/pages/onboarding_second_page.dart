import 'package:flutter/material.dart';

import '../constant/app_colors.dart';
import '../widgets/onboarding_background.dart';
import '../widgets/onboarding_controls_widgets.dart';

import 'onboarding_third_page.dart';

class OnboardingSecondPage extends StatelessWidget {
  const OnboardingSecondPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: OnboardingBackground(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(
            28, 20, 28, 32,
          ),

          child: Column(
            children: [
              Expanded(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    // Complaint icon
                    Container(
                      width: 220,
                      height: 220,
                      decoration: const BoxDecoration(
                        color: AppColors.white,
                        shape: BoxShape.circle,
                      ),

                      child: const Icon(
                        Icons.assignment_turned_in_outlined,
                        size: 100,
                        color: AppColors.primaryBlue,
                      ),
                    ),

                    const SizedBox(height: 48),

                    // Heading
                    const Text(
                      'Report Issues,\nTrack Progress',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.w800,
                        height: 1.2,
                        color: AppColors.darkNavy,
                      ),
                    ),

                    const SizedBox(height: 16),

                    // Description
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

              // Bottom controls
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
                  Navigator.pushReplacement(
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