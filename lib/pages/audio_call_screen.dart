import 'package:flutter/material.dart';
import 'package:permission_handler/permission_handler.dart';
import '../core/app_theme.dart';

class AudioCallScreen extends StatefulWidget {
  const AudioCallScreen({super.key});

  @override
  State<AudioCallScreen> createState() => _AudioCallScreenState();
}

class _AudioCallScreenState extends State<AudioCallScreen> {
  @override
  void initState() {
    super.initState();
    _requestPermission();
  }

  Future<void> _requestPermission() async {
    await Permission.microphone.request();
  }

  @override
  Widget build(BuildContext context) {
    final args = ModalRoute.of(context)!.settings.arguments as Map<String, dynamic>;
    final name = args['name'] ?? args['email'].split('@')[0];

    return Scaffold(
      backgroundColor: const Color(0xFF1A1A1A),
      body: Container(
        width: double.infinity,
        decoration: BoxDecoration(
          gradient: RadialGradient(
            center: Alignment.center,
            radius: 1.0,
            colors: [AppTheme.green.withOpacity(0.1), Colors.transparent],
          ),
        ),
        child: Column(
          children: [
            const SizedBox(height: 100),
            const Text(
              "Audio Call",
              style: TextStyle(color: AppTheme.green, fontWeight: FontWeight.w800, fontSize: 16),
            ),
            const SizedBox(height: 10),
            Text(
              name,
              style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w900, fontSize: 32),
            ),
            const SizedBox(height: 8),
            const Text(
              "00:45",
              style: TextStyle(color: Colors.white60, fontSize: 18, fontWeight: FontWeight.w500),
            ),
            const Spacer(),
            
            // Pulsing Avatar Mock
            Stack(
              alignment: Alignment.center,
              children: [
                Container(
                  width: 200,
                  height: 200,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(color: AppTheme.green.withOpacity(0.2), width: 2),
                  ),
                ),
                Container(
                  width: 170,
                  height: 170,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(color: AppTheme.green.withOpacity(0.4), width: 2),
                  ),
                ),
                CircleAvatar(
                  radius: 70,
                  backgroundColor: AppTheme.green.withOpacity(0.15),
                  child: const Icon(Icons.person, size: 80, color: AppTheme.green),
                ),
              ],
            ),
            
            const Spacer(),
            
            // Controls
            Padding(
              padding: const EdgeInsets.only(bottom: 60),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  _btn(Icons.volume_up_rounded, "Speaker", () {}),
                  _btn(Icons.mic_off_rounded, "Mute", () {}),
                  _btn(Icons.call_end_rounded, "End", () => Navigator.pop(context), color: Colors.redAccent),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _btn(IconData icon, String label, VoidCallback onTap, {Color? color}) {
    return Column(
      children: [
        InkWell(
          onTap: onTap,
          child: Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              color: color?.withOpacity(0.2) ?? Colors.white.withOpacity(0.08),
              shape: BoxShape.circle,
              border: Border.all(color: color?.withOpacity(0.4) ?? Colors.white12),
            ),
            child: Icon(icon, color: color ?? Colors.white70, size: 28),
          ),
        ),
        const SizedBox(height: 10),
        Text(label, style: const TextStyle(color: Colors.white54, fontSize: 12, fontWeight: FontWeight.w800)),
      ],
    );
  }
}
