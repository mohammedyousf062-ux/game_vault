import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

import '../theme/app_theme.dart';
import 'onboarding_page.dart';

class SplashPage extends StatefulWidget {
  final ValueChanged<bool> onThemeChanged;

  const SplashPage({super.key, required this.onThemeChanged});

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage> {
  @override
  void initState() {
    super.initState();
    // Wait 3 seconds, then open the onboarding.
    Future.delayed(const Duration(seconds: 3), () {
      if (!mounted) return;
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (_) => OnboardingPage(onThemeChanged: widget.onThemeChanged),
        ),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [AppTheme.primary, AppTheme.navy],
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.sports_esports, size: 110, color: Colors.white)
                .animate()
                .fadeIn(duration: 700.ms)
                .scale(begin: const Offset(0.6, 0.6)),
            const SizedBox(height: 16),
            Text(
              'app_name'.tr(),
              style: const TextStyle(
                fontSize: 34,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ).animate().fadeIn(delay: 500.ms),
            const SizedBox(height: 6),
            Text(
              'tagline'.tr(),
              style: const TextStyle(fontSize: 16, color: Colors.white70),
            ).animate().fadeIn(delay: 900.ms),
          ],
        ),
      ),
    );
  }
}
