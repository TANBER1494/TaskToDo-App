import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/auth_provider.dart';
import 'home_screen.dart';
import 'login_screen.dart';

class AuthWrapper extends StatelessWidget {
  const AuthWrapper({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<AuthProvider>(
      builder: (context, authProvider, child) {
        // إذا كان المستخدم مسجلاً للدخول، انقله للشاشة الرئيسية
        if (authProvider.isAuthenticated) {
          return const HomeScreen();
        }
        // غير ذلك، اعرض شاشة تسجيل الدخول
        return const LoginScreen();
      },
    );
  }
}