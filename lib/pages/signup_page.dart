import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

import '../theme/app_theme.dart';
import '../widgets/custom_button.dart';
import '../widgets/custom_text_field.dart';
import 'home_page.dart';

class SignUpPage extends StatelessWidget {
  final ValueChanged<bool> onThemeChanged;

  const SignUpPage({super.key, required this.onThemeChanged});

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return Scaffold(
      // The AppBar gives us a Back arrow automatically (Navigator.pop).
      appBar: AppBar(title: Text('sign_up'.tr())),
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(AppTheme.padding * 1.5),
            child: Column(
              children: [
                Text(
                  'create_account'.tr(),
                  style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 4),
                Text(
                  'signup_subtitle'.tr(),
                  style: TextStyle(color: scheme.onSurfaceVariant),
                ),
                const SizedBox(height: 28),
                CustomTextField(label: 'full_name'.tr(), icon: Icons.person_outline),
                const SizedBox(height: AppTheme.padding),
                CustomTextField(
                  label: 'email'.tr(),
                  icon: Icons.email_outlined,
                  keyboardType: TextInputType.emailAddress,
                ),
                const SizedBox(height: AppTheme.padding),
                CustomTextField(
                  label: 'password'.tr(),
                  icon: Icons.lock_outline,
                  isPassword: true,
                ),
                const SizedBox(height: AppTheme.padding),
                CustomTextField(
                  label: 'confirm_password'.tr(),
                  icon: Icons.lock_outline,
                  isPassword: true,
                ),
                const SizedBox(height: 24),
                CustomButton(
                  text: 'create_account'.tr(),
                  onPressed: () {
                    // Open Home and remove Login/Sign up from the back stack.
                    Navigator.pushAndRemoveUntil(
                      context,
                      MaterialPageRoute(
                        builder: (_) => HomePage(onThemeChanged: onThemeChanged),
                      ),
                      (route) => false,
                    );
                  },
                ),
                const SizedBox(height: 12),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text('have_account'.tr()),
                    TextButton(
                      onPressed: () => Navigator.pop(context),
                      child: Text('login'.tr()),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
