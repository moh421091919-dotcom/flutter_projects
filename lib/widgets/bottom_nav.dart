import 'package:flutter/material.dart';
import '../core/app_theme.dart';

class BottomNav extends StatelessWidget {
  final int current;
  final Function(int) onTap;
  const BottomNav({super.key, required this.current, required this.onTap});

  @override
  Widget build(BuildContext context) {
    Widget item(int i, IconData icon, String label) {
      final active = i == current;
      return Expanded(
        child: InkWell(
          onTap: () => onTap(i),
          borderRadius: BorderRadius.circular(12),
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 8),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  icon,
                  color: active ? AppTheme.green : AppTheme.g(0.65),
                  size: active ? 28 : 24,
                ),
                const SizedBox(height: 4),
                Text(
                  label,
                  style: TextStyle(
                    fontSize: 10,
                    fontWeight: active ? FontWeight.w900 : FontWeight.w700,
                    color: active ? AppTheme.green : AppTheme.g(0.45),
                  ),
                ),
              ],
            ),
          ),
        ),
      );
    }

    return Container(
      decoration: BoxDecoration(
        color: AppTheme.white,
        border: Border(top: BorderSide(color: AppTheme.g(0.20))),
      ),
      child: Row(
        children: [
          item(0, Icons.person_outline_rounded, "أنا"),
          item(1, Icons.chat_bubble_outline_rounded, "الدردشات"),
          item(2, Icons.groups_outlined, "المجتمعات"),
          item(3, Icons.call_outlined, "المكالمات"),
          item(4, Icons.settings_outlined, "الإعدادات"),
        ],
      ),
    );
  }
}
