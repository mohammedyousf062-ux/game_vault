import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

import 'package:provider/provider.dart';

import '../providers/user_provider.dart';
import '../theme/app_theme.dart';
import '../widgets/custom_button.dart';
import '../widgets/custom_text_field.dart';
import 'home_page.dart';
import 'signup_page.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _email = TextEditingController();
  final _password = TextEditingController();

  @override
  void dispose() {
    _email.dispose();
    _password.dispose();
    super.dispose();
  }

  void _showError(String key) {
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text(key.tr())));
  }

  void _openHome() {
    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (_) => const HomePage()),
      (route) => false,
    );
  }

  Future<void> _submit(Future<bool> Function() action) async {
    final success = await action();
    if (!mounted) return;
    final error = context.read<UserProvider>().errorKey;
    if (success) {
      _openHome();
    } else if (error != null) {
      _showError(error);
    }
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final user = context.watch<UserProvider>();

    return Scaffold(
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(AppTheme.padding * 1.5),
            child: Column(
              children: [
                Icon(Icons.sports_esports, size: 72, color: scheme.primary),
                const SizedBox(height: 16),
                Text(
                  'welcome_back'.tr(),
                  style: const TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'login_subtitle'.tr(),
                  style: TextStyle(color: scheme.onSurfaceVariant),
                ),
                const SizedBox(height: 32),
                CustomTextField(
                  label: 'email'.tr(),
                  icon: Icons.email_outlined,
                  controller: _email,
                  keyboardType: TextInputType.emailAddress,
                ),
                const SizedBox(height: AppTheme.padding),
                CustomTextField(
                  label: 'password'.tr(),
                  icon: Icons.lock_outline,
                  controller: _password,
                  isPassword: true,
                ),
                const SizedBox(height: 24),
                CustomButton(
                  text: 'login'.tr(),
                  isLoading: user.isLoading,
                  onPressed: () {
                    final email = _email.text.trim();
                    if (email.isEmpty || _password.text.isEmpty) {
                      _showError('error_empty');
                      return;
                    }
                    _submit(() => user.login(email, _password.text));
                  },
                ),
                const SizedBox(height: 12),
                OutlinedButton.icon(
                  onPressed: user.isLoading
                      ? null
                      : () => _submit(user.signInWithGoogle),
                  icon: const Text(
                    'G',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  label: Text('google'.tr()),
                  style: OutlinedButton.styleFrom(
                    minimumSize: const Size.fromHeight(52),
                  ),
                ),
                const SizedBox(height: 12),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text('no_account'.tr()),
                    TextButton(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (_) => const SignUpPage()),
                        );
                      },
                      child: Text('sign_up'.tr()),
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
