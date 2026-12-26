import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

import 'package:provider/provider.dart';

import '../providers/language_provider.dart';
import '../providers/theme_provider.dart';
import '../providers/user_provider.dart';
import '../theme/app_theme.dart';
import '../widgets/custom_button.dart';
import '../widgets/settings_tile.dart';
import 'login_page.dart';

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = context.watch<ThemeProvider>();
    context.watch<LanguageProvider>();
    Localizations.localeOf(context); // rebuild when the language changes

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
                onPressed: () =>
                    context.read<LanguageProvider>().toggle(context),
                child: Text('other_language'.tr()),
              ),
            ),
            SettingsTile(
              icon: Icons.dark_mode,
              title: 'dark_mode'.tr(),
              trailing: Switch(
                value: theme.isDark,
                onChanged: theme.changeTheme,
              ),
            ),
            const Spacer(),
            CustomButton(
              text: 'logout'.tr(),
              icon: Icons.logout,
              onPressed: () async {
                await context.read<UserProvider>().logout();
                if (!context.mounted) return;
                Navigator.pushAndRemoveUntil(
                  context,
                  MaterialPageRoute(builder: (_) => const LoginPage()),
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
