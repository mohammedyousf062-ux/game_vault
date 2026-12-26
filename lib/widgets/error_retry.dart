import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

/// Message + retry button when a request fails.
class ErrorRetry extends StatelessWidget {
  final VoidCallback onRetry;

  const ErrorRetry({super.key, required this.onRetry});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text('error_loading'.tr()),
          const SizedBox(height: 12),
          FilledButton(onPressed: onRetry, child: Text('retry'.tr())),
        ],
      ),
    );
  }
}
