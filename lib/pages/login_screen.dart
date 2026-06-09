import 'package:flutter/material.dart';
import '../core/app_theme.dart';
import '../core/routes.dart';
import '../services/auth_service.dart';
import '../widgets/rtl_scaffold.dart';
import '../widgets/primary_button.dart';
import '../widgets/pill_text_field.dart';

class LoginScreen extends StatefulWidget {
  static const String id = 'LoginScreen';
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _emailC = TextEditingController();
  final _passC = TextEditingController();
  final _auth = AuthService();

  bool _loading = false;
  bool _obscure = true;

  void _toast(String msg) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        backgroundColor: AppTheme.green,
        content: Text(
          msg,
          style: const TextStyle(color: AppTheme.white, fontWeight: FontWeight.w800),
        ),
      ),
    );
  }

  Future<void> _login() async {
    if (_emailC.text.trim().isEmpty || _passC.text.isEmpty) {
      print("Login button pressed: Fields are empty");
      _toast("يرجى ملء جميع الحقول");
      return;
    }

    print("Login button pressed: Attempting login with ${_emailC.text}");

    setState(() => _loading = true);
    try {
      await _auth.signInWithEmail(email: _emailC.text.trim(), password: _passC.text);
      if (mounted) Navigator.pushReplacementNamed(context, Routes.chatList);
    } catch (e) {
      print("Login error: $e");
      _toast("فشل تسجيل الدخول: $e");
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  Future<void> _googleLogin() async {
    print("Google Login button pressed");
    setState(() => _loading = true);
    try {
      await _auth.signInWithGoogle();
      if (mounted) Navigator.pushReplacementNamed(context, Routes.chatList);
    } catch (e) {
      print("Google login error: $e");
      if (e.toString() != "Exception: Cancelled") {
        _toast("فشل تسجيل الدخول عبر جوجل: $e");
      }
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  @override
  void dispose() {
    _emailC.dispose();
    _passC.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return RTLScaffold(
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 40),
        child: Column(
          children: [
            const SizedBox(height: 30),
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: AppTheme.white,
                borderRadius: BorderRadius.circular(30),
                border: Border.all(color: AppTheme.g(0.20)),
              ),
              child: Icon(Icons.chat_bubble_rounded, size: 60, color: AppTheme.green),
            ),
            const SizedBox(height: 24),
            const Text(
              "تسجيل الدخول",
              style: TextStyle(fontSize: 32, fontWeight: FontWeight.w900, color: AppTheme.green),
            ),
            const SizedBox(height: 8),
            Text(
              "مرحباً بك مجدداً في دردشة!",
              style: TextStyle(color: AppTheme.g(0.65), fontWeight: FontWeight.w900),
            ),
            const SizedBox(height: 40),
            _label("البريد الإلكتروني"),
            const SizedBox(height: 10),
            PillTextField(
              controller: _emailC,
              hint: "example@email.com",
              keyboardType: TextInputType.emailAddress,
              suffix: const Icon(Icons.email_outlined, color: AppTheme.green),
            ),
            const SizedBox(height: 20),
            _label("كلمة المرور"),
            const SizedBox(height: 10),
            PillTextField(
              controller: _passC,
              hint: "••••••••",
              obscureText: _obscure,
              prefix: IconButton(
                onPressed: () => setState(() => _obscure = !_obscure),
                icon: Icon(
                  _obscure ? Icons.visibility_off_outlined : Icons.visibility_outlined,
                  color: AppTheme.green,
                ),
              ),
            ),
            const SizedBox(height: 40),
            if (_loading)
              CircularProgressIndicator(color: AppTheme.green)
            else ...[
              PrimaryButton(text: "دخول", onPressed: _login),
              const SizedBox(height: 16),
              OutlinedButton.icon(
                style: OutlinedButton.styleFrom(
                  fixedSize: const Size(double.infinity, 58),
                  side: BorderSide(color: AppTheme.g(0.25), width: 1.2),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                ),
                onPressed: _googleLogin,
                icon: const Icon(Icons.g_mobiledata, color: AppTheme.green, size: 36),
                label: const Text(
                  "دخول عبر جوجل",
                  style: TextStyle(color: AppTheme.green, fontWeight: FontWeight.w900, fontSize: 16),
                ),
              ),
            ],
            const SizedBox(height: 24),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  "ليس لديك حساب؟ ",
                  style: TextStyle(color: AppTheme.g(0.65), fontWeight: FontWeight.w900),
                ),
                GestureDetector(
                  onTap: () => Navigator.pushNamed(context, Routes.signup),
                  child: const Text(
                    "أنشئ حساباً",
                    style: TextStyle(color: AppTheme.green, fontWeight: FontWeight.w900),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _label(String t) => Align(
        alignment: Alignment.centerRight,
        child: Text(
          t,
          style: const TextStyle(color: AppTheme.green, fontWeight: FontWeight.w900),
        ),
      );
}