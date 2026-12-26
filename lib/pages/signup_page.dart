import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

import 'package:provider/provider.dart';

import '../providers/user_provider.dart';
import '../theme/app_theme.dart';
import '../widgets/custom_button.dart';
import '../widgets/custom_text_field.dart';
import 'home_page.dart';

class SignUpPage extends StatefulWidget {
  const SignUpPage({super.key});

  @override
  State<SignUpPage> createState() => _SignUpPageState();
}

class _SignUpPageState extends State<SignUpPage> {
  final _name = TextEditingController();
  final _email = TextEditingController();
  final _password = TextEditingController();
  final _confirm = TextEditingController();

  @override
  void dispose() {
    _name.dispose();
    _email.dispose();
    _password.dispose();
    _confirm.dispose();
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

  Future<void> _createAccount() async {
    final name = _name.text.trim();
    final email = _email.text.trim();
    if (name.isEmpty || email.isEmpty || _password.text.isEmpty) {
      _showError('error_empty');
      return;
    }
    if (_password.text != _confirm.text) {
      _showError('error_match');
      return;
    }
    final user = context.read<UserProvider>();
    final success = await user.signUp(name, email, _password.text);
    if (!mounted) return;
    if (success) {
      _openHome();
    } else if (user.errorKey != null) {
      _showError(user.errorKey!);
    }
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final user = context.watch<UserProvider>();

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
                  style: const TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'signup_subtitle'.tr(),
                  style: TextStyle(color: scheme.onSurfaceVariant),
                ),
                const SizedBox(height: 28),
                CustomTextField(
                  label: 'full_name'.tr(),
                  icon: Icons.person_outline,
                  controller: _name,
                ),
                const SizedBox(height: AppTheme.padding),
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
                const SizedBox(height: AppTheme.padding),
                CustomTextField(
                  label: 'confirm_password'.tr(),
                  icon: Icons.lock_outline,
                  controller: _confirm,
                  isPassword: true,
                ),
                const SizedBox(height: 24),
                CustomButton(
                  text: 'create_account'.tr(),
                  isLoading: user.isLoading,
                  onPressed: _createAccount,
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
