import 'package:flutter/material.dart';
import '../core/app_theme.dart';
import '../core/routes.dart';
import '../widgets/rtl_scaffold.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    Future.delayed(const Duration(milliseconds: 800), () {
      if (context.mounted) {
        Navigator.pushReplacementNamed(context, Routes.gate);
      }
    });

    return RTLScaffold(
      body: Center(
        child: Container(
          padding: const EdgeInsets.all(26),
          decoration: BoxDecoration(
            color: AppTheme.white,
            borderRadius: BorderRadius.circular(34),
            border: Border.all(color: AppTheme.g(0.25)),
          ),
          child: Icon(Icons.chat_bubble_rounded, size: 46, color: AppTheme.green),
        ),
      ),
    );
  }
}
