import 'package:flutter/material.dart';
import '../core/app_theme.dart';
import '../core/routes.dart';
import '../services/auth_service.dart';
import '../widgets/rtl_scaffold.dart';
import '../widgets/top_back.dart';
import '../widgets/primary_button.dart';
import '../widgets/pill_text_field.dart';

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  final _emailC = TextEditingController();
  final _passC = TextEditingController();
  final _confirmC = TextEditingController();
  final _auth = AuthService();

  bool _loading = false;
  bool _ob1 = true;
  bool _ob2 = true;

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

  Future<void> _signup() async {
    if (_passC.text != _confirmC.text) {
      _toast("كلمتا المرور غير متطابقتين");
      return;
    }
    setState(() => _loading = true);
    try {
      await _auth.signUpWithEmail(email: _emailC.text, password: _passC.text);
      if (mounted) Navigator.pushReplacementNamed(context, Routes.chatList);
    } catch (e) {
      _toast(e.toString());
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  @override
  void dispose() {
    _emailC.dispose();
    _passC.dispose();
    _confirmC.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return RTLScaffold(
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 18),
        child: Column(
          children: [
            const TopBack(),
            const SizedBox(height: 12),
            Icon(Icons.person_add_alt_1_rounded, color: AppTheme.green, size: 70),
            const SizedBox(height: 14),
            const Text(
              "إنشاء حساب",
              style: TextStyle(fontSize: 30, fontWeight: FontWeight.w900, color: AppTheme.green),
            ),
            const SizedBox(height: 6),
            Text("سجل الآن وابدأ الدردشة",
                style: TextStyle(color: AppTheme.g(0.65), fontWeight: FontWeight.w900)),
            const SizedBox(height: 20),
            _label("البريد الإلكتروني"),
            const SizedBox(height: 10),
            PillTextField(
              controller: _emailC,
              hint: "example@email.com",
              keyboardType: TextInputType.emailAddress,
              suffix: const Icon(Icons.mail_rounded, color: AppTheme.green),
            ),
            const SizedBox(height: 16),
            _label("كلمة المرور"),
            const SizedBox(height: 10),
            PillTextField(
              controller: _passC,
              hint: "••••••••",
              obscureText: _ob1,
              prefix: IconButton(
                onPressed: () => setState(() => _ob1 = !_ob1),
                icon: Icon(_ob1 ? Icons.visibility_off_outlined : Icons.visibility_outlined,
                    color: AppTheme.green),
              ),
            ),
            const SizedBox(height: 16),
            _label("تأكيد كلمة المرور"),
            const SizedBox(height: 10),
            PillTextField(
              controller: _confirmC,
              hint: "••••••••",
              obscureText: _ob2,
              prefix: IconButton(
                onPressed: () => setState(() => _ob2 = !_ob2),
                icon: Icon(_ob2 ? Icons.visibility_off_outlined : Icons.visibility_outlined,
                    color: AppTheme.green),
              ),
            ),
            const SizedBox(height: 26),
            if (_loading)
              CircularProgressIndicator(color: AppTheme.green)
            else
              PrimaryButton(text: "تسجيل الحساب", onPressed: _signup),
            const SizedBox(height: 18),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text("لديك حساب بالفعل؟ ",
                    style: TextStyle(color: AppTheme.g(0.65), fontWeight: FontWeight.w900)),
                GestureDetector(
                  onTap: () => Navigator.pushReplacementNamed(context, Routes.login),
                  child: const Text("تسجيل الدخول",
                      style: TextStyle(color: AppTheme.green, fontWeight: FontWeight.w900)),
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
        child: Text(t, style: const TextStyle(color: AppTheme.green, fontWeight: FontWeight.w900)),
      );
}
