import 'package:flutter/material.dart';
import '../core/app_theme.dart';
import '../widgets/rtl_scaffold.dart';
import '../widgets/top_back.dart';

class PrivacySettingsScreen extends StatelessWidget {
  const PrivacySettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return RTLScaffold(
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        child: Column(
          children: [
            const TopBack(),
            const SizedBox(height: 10),
            const Text(
              "إعدادات الخصوصية",
              style: TextStyle(color: AppTheme.green, fontWeight: FontWeight.w900, fontSize: 20),
            ),
            const SizedBox(height: 18),
            _row("آخر ظهور"),
            const SizedBox(height: 10),
            _row("الصورة الشخصية"),
            const SizedBox(height: 10),
            _row("مؤشرات قراءة الرسائل"),
          ],
        ),
      ),
    );
  }

  Widget _row(String title) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      decoration: BoxDecoration(
        color: AppTheme.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: AppTheme.g(0.25)),
      ),
      child: Row(
        children: [
          Expanded(
            child: Text(title,
                style: const TextStyle(color: AppTheme.green, fontWeight: FontWeight.w900)),
          ),
          const Icon(Icons.chevron_left_rounded, color: AppTheme.green),
        ],
      ),
    );
  }
}
