/*

AUTH GATE - This will continuously listen for auth state changes.import 'import 'import '

-------------------------------------------------------------------------------------------
unauthenticated ->Login Page
authenticated -> Home Page
*/

import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import 'package:receitas/features/auth/presentation/login_screen.dart';
import 'package:receitas/features/home/presentation/shell_screen.dart';

class AuthGate extends StatelessWidget {
  const AuthGate({super.key});

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<AuthState>(
      stream: Supabase.instance.client.auth.onAuthStateChange,
      builder: (context, snapshot) {
        // loading
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        }

        final session = snapshot.data?.session;

        if (session != null) {
          // ✅ home = ShellScreen
          return const ShellScreen();
        } else {
          return const LoginScreen();
        }
      },
    );
  }
}
