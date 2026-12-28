import 'package:flutter/material.dart';
import '../constant/app_colors.dart';

class OnboardingBackground extends StatelessWidget {
  final Widget child;

  const OnboardingBackground({
    super.key,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,

      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            AppColors.lightBlue,
            AppColors.background,
            AppColors.background,
          ],
        ),
      ),

      child: SafeArea(
        child: Stack(
          children: [
            // Top-right decorative circle
            Positioned(
              top: -60,
              right: -50,
              child: _circle(
                200,
                AppColors.primaryBlue.withOpacity(0.10),
              ),
            ),

            // Bottom-left decorative circle
            Positioned(
              bottom: 100,
              left: -70,
              child: _circle(
                220,
                AppColors.teal.withOpacity(0.10),
              ),
            ),

            child,
          ],
        ),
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