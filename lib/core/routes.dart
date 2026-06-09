import 'package:flutter/material.dart';
import '../pages/splash_page.dart';
import '../widgets/auth_gate.dart';
import '../pages/login_screen.dart';
import '../pages/signup_screen.dart';
import '../pages/chat_list_screen.dart';
import '../pages/chat_screen.dart';
import '../pages/profile_screen.dart';
import '../pages/settings_screen.dart';
import '../pages/privacy_settings_screen.dart';
import '../pages/audio_call_screen.dart';
import '../pages/video_call_screen.dart';

class Routes {
  static const splash = '/';
  static const gate = '/gate';
  static const login = '/login';
  static const signup = '/signup';
  static const chatList = '/chat_list';
  static const chat = '/chat';
  static const profile = '/profile';
  static const settings = '/settings';
  static const privacy = '/privacy';
  static const audioCall = '/audio_call';
  static const videoCall = '/video_call';

  static Map<String, WidgetBuilder> map = {
    splash: (_) => const SplashScreen(),
    gate: (_) => const AuthGate(),
    login: (_) => const LoginScreen(),
    signup: (_) => const SignUpScreen(),
    chatList: (_) => const ChatListScreen(),
    chat: (_) => const ChatScreen(),
    profile: (_) => const ProfileScreen(),
    settings: (_) => const SettingsScreen(),
    privacy: (_) => const PrivacySettingsScreen(),
    audioCall: (_) => const AudioCallScreen(),
    videoCall: (_) => const VideoCallScreen(),
  };
}
