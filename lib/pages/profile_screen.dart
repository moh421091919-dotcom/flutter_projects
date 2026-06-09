import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../core/app_theme.dart';
import '../widgets/rtl_scaffold.dart';
import '../widgets/top_back.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final user = FirebaseAuth.instance.currentUser;
    final name = user?.displayName ?? user?.email?.split('@')[0] ?? "مستخدم";

    return RTLScaffold(
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
        child: Column(
          children: [
            const TopBack(),
            const SizedBox(height: 10),
            CircleAvatar(
              radius: 60,
              backgroundColor: AppTheme.g(0.10),
              backgroundImage: user?.photoURL != null ? NetworkImage(user!.photoURL!) : null,
              child: user?.photoURL == null ? Icon(Icons.person, size: 54, color: AppTheme.green) : null,
            ),
            const SizedBox(height: 16),
            Text(
              name,
              style: const TextStyle(color: AppTheme.green, fontWeight: FontWeight.w900, fontSize: 24),
            ),
            Text(
              user?.email ?? "",
              style: TextStyle(color: AppTheme.g(0.65), fontWeight: FontWeight.w800),
            ),
            const SizedBox(height: 30),
            _infoTile(Icons.info_outline_rounded, "الحالة", "متوفر حالياً"),
            const SizedBox(height: 12),
            _infoTile(Icons.phone_outlined, "رقم الهاتف", "غير متوفر"),
          ],
        ),
      ),
    );
  }

  Widget _infoTile(IconData icon, String label, String value) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppTheme.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: AppTheme.g(0.15)),
      ),
      child: Row(
        children: [
          Icon(icon, color: AppTheme.green),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(label, style: TextStyle(color: AppTheme.g(0.55), fontSize: 12, fontWeight: FontWeight.w900)),
                Text(value, style: const TextStyle(color: AppTheme.green, fontWeight: FontWeight.w900)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
