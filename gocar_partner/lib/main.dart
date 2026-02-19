import 'package:flutter/material.dart';
import 'package:gocar_partner/core/theme/app_theme.dart';
import 'package:gocar_partner/features/auth/presentation/pages/partner_login_screen.dart';

void main() {
  runApp(const GocarPartnerApp());
}

class GocarPartnerApp extends StatelessWidget {
  const GocarPartnerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Gocar Partner',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.darkTheme,
      home: const PartnerLoginScreen(),
    );
  }
}
