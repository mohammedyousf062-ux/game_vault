import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:introduction_screen/introduction_screen.dart';

import '../theme/app_theme.dart';
import '../widgets/onboarding_image.dart';
import 'login_page.dart';

class OnboardingPage extends StatelessWidget {
  final ValueChanged<bool> onThemeChanged;

  const OnboardingPage({super.key, required this.onThemeChanged});

  void _goToLogin(BuildContext context) {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => LoginPage(onThemeChanged: onThemeChanged)),
    );
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    final decoration = PageDecoration(
      titleTextStyle: TextStyle(
        fontSize: 26,
        fontWeight: FontWeight.bold,
        color: scheme.onSurface,
      ),
      bodyTextStyle: TextStyle(fontSize: 16, color: scheme.onSurfaceVariant),
    );

    return IntroductionScreen(
      globalBackgroundColor: Theme.of(context).scaffoldBackgroundColor,
      pages: [
        PageViewModel(
          title: 'onb1_title'.tr(),
          body: 'onb1_body'.tr(),
          image: const OnboardingImage(icon: Icons.sports_esports),
          decoration: decoration,
        ),
        PageViewModel(
          title: 'onb2_title'.tr(),
          body: 'onb2_body'.tr(),
          image: const OnboardingImage(icon: Icons.favorite),
          decoration: decoration,
        ),
        PageViewModel(
          title: 'onb3_title'.tr(),
          body: 'onb3_body'.tr(),
          image: const OnboardingImage(icon: Icons.emoji_events),
          decoration: decoration,
        ),
      ],
      showSkipButton: true,
      skip: Text('skip'.tr()),
      next: Text('next'.tr(), style: const TextStyle(fontWeight: FontWeight.bold)),
      done: Text('done'.tr(), style: const TextStyle(fontWeight: FontWeight.bold)),
      onSkip: () => _goToLogin(context),
      onDone: () => _goToLogin(context),
      dotsDecorator: DotsDecorator(
        activeColor: AppTheme.primary,
        size: const Size(10, 10),
        activeSize: const Size(24, 10),
        activeShape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(25),
        ),
      ),
    );
  }
}
