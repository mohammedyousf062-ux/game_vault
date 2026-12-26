import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/password_provider.dart';
import '../theme/app_theme.dart';

/// Our own text field. If it is a password field, it has a show/hide eye.
class CustomTextField extends StatelessWidget {
  final String label;
  final IconData icon;
  final TextEditingController controller;
  final bool isPassword;
  final TextInputType keyboardType;

  const CustomTextField({
    super.key,
    required this.label,
    required this.icon,
    required this.controller,
    this.isPassword = false,
    this.keyboardType = TextInputType.text,
  });

  @override
  Widget build(BuildContext context) {
    // Each field gets its own small provider.
    return ChangeNotifierProvider(
      create: (_) => PasswordProvider(),
      child: Consumer<PasswordProvider>(
        builder: (context, password, child) {
          return TextField(
            controller: controller,
            obscureText: isPassword && password.hidden,
            keyboardType: keyboardType,
            decoration: InputDecoration(
              labelText: label,
              prefixIcon: Icon(icon),
              suffixIcon: isPassword
                  ? IconButton(
                      icon: Icon(
                        password.hidden
                            ? Icons.visibility_off
                            : Icons.visibility,
                      ),
                      onPressed: password.toggle,
                    )
                  : null,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(AppTheme.radius),
              ),
            ),
          );
        },
      ),
    );
  }
}
