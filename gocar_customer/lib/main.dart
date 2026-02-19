import 'package:flutter/material.dart';
import 'package:gocar_customer/core/theme/app_theme.dart';
import 'package:gocar_customer/features/onboarding/presentation/pages/welcome_page.dart';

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
      theme: AppTheme.darkTheme, // Keeping dark theme basic but pages override it
      home: const WelcomePage(),
    );
  }
}
