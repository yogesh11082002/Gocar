import 'package:flutter/material.dart';
import 'package:gocar_customer/core/theme/app_theme.dart';
import 'package:gocar_customer/features/auth/presentation/pages/login_screen.dart';

void main() {
  runApp(const GocarCustomerApp());
}

class GocarCustomerApp extends StatelessWidget {
  const GocarCustomerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Gocar Motor',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.darkTheme,
      home: const LoginScreen(),
    );
  }
}
