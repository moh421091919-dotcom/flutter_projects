import 'package:flutter/material.dart';
import 'package:modal_progress_hud_nsn/modal_progress_hud_nsn.dart';
import 'package:chat_app/constants.dart';
import 'package:chat_app/helper/show_snack_bar.dart';
import 'package:chat_app/pages/register_page.dart';
import 'package:chat_app/pages/home_page.dart';
import 'package:chat_app/services/auth_service.dart';
import 'package:chat_app/widgets/custom_button.dart';
import 'package:chat_app/widgets/custom_text_field.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({Key? key}) : super(key: key);

  static String id = 'loginPage';

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  bool isLoading = false;
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  String? email, password;

  @override
  Widget build(BuildContext context) {
    return ModalProgressHUD(
      inAsyncCall: isLoading,
      child: Scaffold(
        backgroundColor: kPrimaryColor,
        body: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8),
          child: Form(
            key: formKey,
            child: ListView(
              children: [
                const SizedBox(height: 75),
                Image.asset('assets/images/scholar.png', height: 100),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: const [
                    Text(
                      'Scholar Chat',
                      style: TextStyle(
                        fontSize: 32,
                        color: Colors.white,
                        fontFamily: 'Pacifico',
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 75),
                Row(
                  children: const [
                    Text(
                      'LOGIN',
                      style: TextStyle(fontSize: 24, color: Colors.white),
                    ),
                  ],
                ),
                const SizedBox(height: 20),
                CustomTextField(
                  onChanged: (data) => email = data,
                  hintText: 'Email',
                  keyboardType: TextInputType.emailAddress,
                ),
                const SizedBox(height: 10),
                CustomTextField(
                  onChanged: (data) => password = data,
                  hintText: 'Password',
                  obscureText: true,
                ),
                const SizedBox(height: 20),
                CustomButton(
                  onTap: () async {
                    if (!formKey.currentState!.validate()) return;
                    if (email == null || password == null) return;

                    setState(() => isLoading = true);

                    try {
                      await AuthService().loginUser(email: email!, password: password!);
                      if (!mounted) return;
                      Navigator.pushReplacementNamed(context, HomePage.id);
                    } catch (ex) {
                      if (!mounted) return;
                      showSnackBar(context, ex.toString());
                    } finally {
                      if (mounted) setState(() => isLoading = false);
                    }
                  },
                  text: 'LOGIN',
                ),
                const SizedBox(height: 10),
                GestureDetector(
                  onTap: () async {
                    setState(() => isLoading = true);

                    try {
                      await AuthService().signInWithGoogle();
                      if (!mounted) return;
                      Navigator.pushReplacementNamed(context, HomePage.id);
                    } catch (ex) {
                      if (!mounted) return;
                      showSnackBar(context, ex.toString());
                    } finally {
                      if (mounted) setState(() => isLoading = false);
                    }
                  },
                  child: Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    width: double.infinity,
                    height: 60,
                    child: const Center(child: Text('Sign in with Google')),
                  ),
                ),
                const SizedBox(height: 10),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Text(
                      'don\'t have an account ?',
                      style: TextStyle(color: Colors.white),
                    ),
                    GestureDetector(
                      onTap: () => Navigator.pushNamed(context, RegisterPage.id),
                      child: const Text(
                        '  Register',
                        style: TextStyle(color: Color(0xffC7EDE6)),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}