
import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart';
import 'package:public_transport_complaint_portal_app/constant/app_colors.dart';
import 'package:public_transport_complaint_portal_app/widgets/onboarding_controls_widgets.dart';

import 'onboarding_second_page.dart';
import 'onboarding_third_page.dart';

class OnboardingFirstPage extends StatelessWidget {
  const OnboardingFirstPage({super.key});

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

                      // Public transport ko lagi bus ko icon dekhaeko ho.
                      child: const Icon(
                        Icons.directions_bus_outlined,
                        size: 105,
                        color: AppColors.primaryBlue,
                      ),
                    ),

                    const SizedBox(height: 48),

                    const Text(
                      'Your Voice for\nBetter Public Transport',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.w800,
                        color: AppColors.darkNavy,
                      ),
                    ),

                    const SizedBox(height: 16),

                    const Text(
                      'A simple way to report public transport '
                      'problems and help make every journey safer '
                      'and better.',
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

              // Onboarding ko first page ko indicator ra buttons dekhauncha.
              OnboardingControlsWidget(
                currentIndex: 0,
                onNext: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) =>
                          const OnboardingSecondPage(),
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
