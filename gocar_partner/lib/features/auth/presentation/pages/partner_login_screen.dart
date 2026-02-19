import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:gocar_partner/core/theme/app_theme.dart';
import 'package:gocar_partner/features/cleaner/presentation/pages/cleaner_dashboard.dart';
import 'package:gocar_partner/features/supervisor/presentation/pages/supervisor_dashboard.dart';
import 'package:gocar_partner/features/franchise/presentation/pages/franchise_dashboard.dart';
import 'package:gocar_partner/features/admin/presentation/pages/admin_dashboard.dart';

class PartnerLoginScreen extends StatefulWidget {
  const PartnerLoginScreen({super.key});

  @override
  State<PartnerLoginScreen> createState() => _PartnerLoginScreenState();
}

class _PartnerLoginScreenState extends State<PartnerLoginScreen> {
  String selectedRole = 'Cleaner';
  final _idController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _obscurePassword = true;

  final Map<String, Map<String, dynamic>> _roleInfo = {
    'Cleaner': {
      'icon': Icons.cleaning_services_rounded,
      'color': const Color(0xFF42A5F5),
      'desc': 'Field cleaning operations',
    },
    'Supervisor': {
      'icon': Icons.supervisor_account_rounded,
      'color': const Color(0xFF66BB6A),
      'desc': 'Team & quality management',
    },
    'Franchise': {
      'icon': Icons.store_rounded,
      'color': const Color(0xFFFF7043),
      'desc': 'Business partner portal',
    },
    'Admin': {
      'icon': Icons.admin_panel_settings_rounded,
      'color': const Color(0xFFAB47BC),
      'desc': 'System administration',
    },
  };

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 40),
              // Header
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [
                          AppTheme.primary.withOpacity(0.2),
                          AppTheme.secondary.withOpacity(0.1),
                        ],
                      ),
                      borderRadius: BorderRadius.circular(18),
                    ),
                    child: const Icon(
                      Icons.engineering_rounded,
                      color: AppTheme.primary,
                      size: 32,
                    ),
                  ),
                  const SizedBox(width: 14),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      ShaderMask(
                        shaderCallback: (bounds) => const LinearGradient(
                          colors: [AppTheme.primary, AppTheme.secondary],
                        ).createShader(bounds),
                        child: const Text(
                          'GOCAR',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                            letterSpacing: 3,
                          ),
                        ),
                      ),
                      const Text(
                        'Partner Portal',
                        style: TextStyle(
                          color: AppTheme.textSecondary,
                          fontSize: 13,
                        ),
                      ),
                    ],
                  ),
                ],
              ).animate().fadeIn(duration: 500.ms),
              const SizedBox(height: 40),
              Text(
                'Sign in to your\npartner account',
                style: Theme.of(context).textTheme.displayMedium,
              ).animate().fadeIn(delay: 200.ms).slideX(begin: -0.1),
              const SizedBox(height: 36),

              // Role Selection
              Text(
                'Select Your Role',
                style: Theme.of(
                  context,
                ).textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w600),
              ).animate().fadeIn(delay: 300.ms),
              const SizedBox(height: 12),
              SizedBox(
                height: 90,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  children: _roleInfo.entries.map((entry) {
                    final isSelected = selectedRole == entry.key;
                    final info = entry.value;
                    return GestureDetector(
                      onTap: () => setState(() => selectedRole = entry.key),
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 300),
                        margin: const EdgeInsets.only(right: 12),
                        padding: const EdgeInsets.symmetric(
                          horizontal: 18,
                          vertical: 14,
                        ),
                        decoration: BoxDecoration(
                          color: isSelected
                              ? (info['color'] as Color).withOpacity(0.15)
                              : AppTheme.surface,
                          borderRadius: BorderRadius.circular(18),
                          border: Border.all(
                            color: isSelected
                                ? (info['color'] as Color).withOpacity(0.5)
                                : Colors.white.withOpacity(0.05),
                            width: isSelected ? 1.5 : 1,
                          ),
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              info['icon'] as IconData,
                              color: isSelected
                                  ? info['color'] as Color
                                  : AppTheme.textSecondary,
                              size: 26,
                            ),
                            const SizedBox(height: 6),
                            Text(
                              entry.key,
                              style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                                color: isSelected
                                    ? info['color'] as Color
                                    : AppTheme.textSecondary,
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  }).toList(),
                ),
              ).animate().fadeIn(delay: 400.ms),
              const SizedBox(height: 28),

              // Login Fields
              TextField(
                controller: _idController,
                decoration: InputDecoration(
                  hintText: '$selectedRole ID or Mobile Number',
                  prefixIcon: const Icon(
                    Icons.person_outline,
                    color: AppTheme.textSecondary,
                  ),
                ),
              ).animate().fadeIn(delay: 500.ms),
              const SizedBox(height: 16),
              TextField(
                controller: _passwordController,
                obscureText: _obscurePassword,
                decoration: InputDecoration(
                  hintText: 'Password',
                  prefixIcon: const Icon(
                    Icons.lock_outline,
                    color: AppTheme.textSecondary,
                  ),
                  suffixIcon: IconButton(
                    icon: Icon(
                      _obscurePassword
                          ? Icons.visibility_off
                          : Icons.visibility,
                      color: AppTheme.textSecondary,
                    ),
                    onPressed: () =>
                        setState(() => _obscurePassword = !_obscurePassword),
                  ),
                ),
              ).animate().fadeIn(delay: 550.ms),
              const SizedBox(height: 12),
              Align(
                alignment: Alignment.centerRight,
                child: TextButton(
                  onPressed: () {},
                  child: const Text(
                    'Forgot Password?',
                    style: TextStyle(color: AppTheme.primary, fontSize: 13),
                  ),
                ),
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: () {
                  Widget dashboard;
                  switch (selectedRole) {
                    case 'Cleaner':
                      dashboard = const CleanerDashboard();
                      break;
                    case 'Supervisor':
                      dashboard = const SupervisorDashboard();
                      break;
                    case 'Franchise':
                      dashboard = const FranchiseDashboard();
                      break;
                    case 'Admin':
                      dashboard = const AdminDashboard();
                      break;
                    default:
                      dashboard = const CleanerDashboard();
                  }
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(builder: (_) => dashboard),
                  );
                },
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Text('Sign In'),
                    const SizedBox(width: 8),
                    Container(
                      padding: const EdgeInsets.all(4),
                      decoration: BoxDecoration(
                        color: Colors.black26,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: const Icon(Icons.arrow_forward, size: 16),
                    ),
                  ],
                ),
              ).animate().fadeIn(delay: 600.ms),
              const SizedBox(height: 32),
              Center(
                child: TextButton(
                  onPressed: () {},
                  child: RichText(
                    text: const TextSpan(
                      style: TextStyle(color: AppTheme.textSecondary),
                      children: [
                        TextSpan(text: 'New partner? '),
                        TextSpan(
                          text: 'Register here',
                          style: TextStyle(
                            color: AppTheme.primary,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ).animate().fadeIn(delay: 700.ms),
            ],
          ),
        ),
      ),
    );
  }
}
