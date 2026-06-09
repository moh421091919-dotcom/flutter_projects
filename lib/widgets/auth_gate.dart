import 'package:flutter/material.dart';
import '../services/auth_service.dart';
import '../core/routes.dart';
import '../widgets/rtl_scaffold.dart';
import '../core/app_theme.dart';

class AuthGate extends StatelessWidget {
  const AuthGate({super.key});

  @override
  Widget build(BuildContext context) {
    final auth = AuthService();

    return RTLScaffold(
      body: StreamBuilder(
        stream: auth.authStateChanges(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(child: CircularProgressIndicator(color: AppTheme.green));
          }

          final user = snapshot.data;
          WidgetsBinding.instance.addPostFrameCallback((_) {
            if (!context.mounted) return;
            Navigator.pushReplacementNamed(
              context,
              user == null ? Routes.login : Routes.chatList,
            );
          });

          return const SizedBox.shrink();
        },
      ),
    );
  }
}
