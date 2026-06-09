import 'package:flutter/material.dart';
import '../core/app_theme.dart';

class TopBack extends StatelessWidget {
  const TopBack({super.key});

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.centerRight,
      child: IconButton(
        onPressed: () => Navigator.maybePop(context),
        icon: const Icon(Icons.arrow_forward_ios_rounded, color: AppTheme.green, size: 24),
      ),
    );
  }
}
