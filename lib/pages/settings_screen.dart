import 'package:flutter/material.dart';
import '../core/app_theme.dart';
import '../core/routes.dart';
import '../services/auth_service.dart';
import '../widgets/rtl_scaffold.dart';
import '../widgets/top_back.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  Future<void> _logout(BuildContext context) async {
    await AuthService().signOut();
    if (context.mounted) {
      Navigator.pushNamedAndRemoveUntil(context, Routes.login, (_) => false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return RTLScaffold(
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        child: Column(
          children: [
            const TopBack(),
            const SizedBox(height: 10),
            const Text(
              "الإعدادات",
              style: TextStyle(color: AppTheme.green, fontWeight: FontWeight.w900, fontSize: 20),
            ),
            const SizedBox(height: 18),
            _tile(
              context,
              "الخصوصية والأمان",
              Icons.lock_rounded,
              () => Navigator.pushNamed(context, Routes.privacy),
            ),
            const SizedBox(height: 12),
            _tile(context, "تسجيل الخروج", Icons.logout_rounded, () => _logout(context)),
          ],
        ),
      ),
    );
  }

  Widget _tile(BuildContext context, String title, IconData icon, VoidCallback onTap) {
    return InkWell(
      onTap: onTap,
      child: Container(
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
            CircleAvatar(
              radius: 18,
              backgroundColor: AppTheme.g(0.10),
              child: Icon(icon, color: AppTheme.green),
            ),
          ],
        ),
      ),
    );
  }
}
