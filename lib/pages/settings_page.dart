import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

import '../theme/app_theme.dart';
import '../widgets/custom_button.dart';
import '../widgets/settings_tile.dart';
import 'login_page.dart';

class SettingsPage extends StatelessWidget {
  final ValueChanged<bool> onThemeChanged;

  const SettingsPage({super.key, required this.onThemeChanged});

  @override
  Widget build(BuildContext context) {
    // Read the real current theme, so the switch is always correct.
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final isArabic = context.locale.languageCode == 'ar';

    return Scaffold(
      appBar: AppBar(title: Text('settings'.tr())),
      body: Padding(
        padding: const EdgeInsets.all(AppTheme.padding),
        child: Column(
          children: [
            SettingsTile(
              icon: Icons.language,
              title: 'language'.tr(),
              trailing: OutlinedButton(
                onPressed: () {
                  // Switch between Arabic and English (easy_localization).
                  context.setLocale(Locale(isArabic ? 'en' : 'ar'));
                },
                child: Text('other_language'.tr()),
              ),
            ),
            SettingsTile(
              icon: Icons.dark_mode,
              title: 'dark_mode'.tr(),
              trailing: Switch(value: isDark, onChanged: onThemeChanged),
            ),
            const Spacer(),
            CustomButton(
              text: 'logout'.tr(),
              icon: Icons.logout,
              onPressed: () {
                Navigator.pushAndRemoveUntil(
                  context,
                  MaterialPageRoute(
                    builder: (_) => LoginPage(onThemeChanged: onThemeChanged),
                  ),
                  (route) => false,
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
