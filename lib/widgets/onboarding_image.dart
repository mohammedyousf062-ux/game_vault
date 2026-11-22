import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

/// The big round picture on each onboarding page.
class OnboardingImage extends StatelessWidget {
  final IconData icon;

  const OnboardingImage({super.key, required this.icon});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        width: 180,
        height: 180,
        decoration: const BoxDecoration(
          shape: BoxShape.circle,
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [AppTheme.primary, AppTheme.navy],
          ),
        ),
        child: Icon(icon, size: 88, color: Colors.white),
      ),
    );
  }
}
