import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:gocar_customer/core/theme/app_theme.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Profile')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            // Profile Header
            _buildProfileHeader(context).animate().fadeIn(duration: 500.ms),
            const SizedBox(height: 28),

            // Payment & Subscription
            _buildSection(context, 'Payments & Subscription', [
              _menuItem(
                Icons.receipt_long,
                'Payment History',
                'View all transactions',
              ),
              _menuItem(
                Icons.file_download_outlined,
                'Download Invoices',
                'PDF invoices',
              ),
              _menuItem(
                Icons.subscriptions_outlined,
                'My Subscriptions',
                'Manage active plans',
              ),
            ]).animate().fadeIn(delay: 200.ms).slideY(begin: 0.08),
            const SizedBox(height: 16),

            // My Cars
            _buildSection(context, 'My Vehicles', [
              _menuItem(
                Icons.directions_car,
                'Manage Cars',
                '2 vehicles added',
              ),
              _menuItem(Icons.qr_code, 'My QR Codes', 'View assigned QR codes'),
            ]).animate().fadeIn(delay: 300.ms).slideY(begin: 0.08),
            const SizedBox(height: 16),

            // Support
            _buildSection(context, 'Support & Feedback', [
              _menuItem(
                Icons.headset_mic_outlined,
                'Help & Support',
                'Get assistance',
              ),
              _menuItem(
                Icons.star_outline,
                'Rate Your Cleaner',
                'Share feedback',
              ),
              _menuItem(
                Icons.report_gmailerrorred_outlined,
                'Raise Complaint',
                'Report issues',
              ),
            ]).animate().fadeIn(delay: 400.ms).slideY(begin: 0.08),
            const SizedBox(height: 16),

            // Settings
            _buildSection(context, 'Settings', [
              _menuItem(
                Icons.location_on_outlined,
                'Manage Addresses',
                'Home, Office, etc.',
              ),
              _menuItem(
                Icons.notifications_outlined,
                'Notifications',
                'Manage preferences',
              ),
              _menuItem(
                Icons.lock_outline,
                'Privacy & Security',
                'Account settings',
              ),
              _menuItem(Icons.info_outline, 'About', 'App version & legal'),
            ]).animate().fadeIn(delay: 500.ms).slideY(begin: 0.08),
            const SizedBox(height: 24),

            // Logout
            Container(
              width: double.infinity,
              decoration: BoxDecoration(
                color: AppTheme.error.withOpacity(0.1),
                borderRadius: BorderRadius.circular(16),
              ),
              child: TextButton.icon(
                onPressed: () {},
                icon: const Icon(Icons.logout, color: AppTheme.error),
                label: const Text(
                  'Logout',
                  style: TextStyle(
                    color: AppTheme.error,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ).animate().fadeIn(delay: 600.ms),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  Widget _buildProfileHeader(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: AppTheme.surface,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: Colors.white.withOpacity(0.05)),
      ),
      child: Row(
        children: [
          Container(
            width: 64,
            height: 64,
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [AppTheme.primary, AppTheme.secondary],
              ),
              borderRadius: BorderRadius.circular(20),
            ),
            child: const Center(
              child: Text(
                'YT',
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 22,
                ),
              ),
            ),
          ),
          const SizedBox(width: 16),
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Yogesh Thakur',
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
                ),
                SizedBox(height: 4),
                Text(
                  '+91 98765 43210',
                  style: TextStyle(color: AppTheme.textSecondary, fontSize: 13),
                ),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: AppTheme.background,
              borderRadius: BorderRadius.circular(14),
            ),
            child: const Icon(
              Icons.edit_outlined,
              size: 18,
              color: AppTheme.primary,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSection(BuildContext context, String title, List<Widget> items) {
    return Container(
      decoration: BoxDecoration(
        color: AppTheme.surface,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.white.withOpacity(0.05)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 18, 20, 8),
            child: Text(
              title,
              style: const TextStyle(
                color: AppTheme.textSecondary,
                fontSize: 12,
                fontWeight: FontWeight.bold,
                letterSpacing: 1,
              ),
            ),
          ),
          ...items,
        ],
      ),
    );
  }

  Widget _menuItem(IconData icon, String title, String subtitle) {
    return ListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 4),
      leading: Container(
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: AppTheme.background,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Icon(icon, color: AppTheme.primary, size: 20),
      ),
      title: Text(
        title,
        style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 15),
      ),
      subtitle: Text(
        subtitle,
        style: const TextStyle(color: AppTheme.textSecondary, fontSize: 12),
      ),
      trailing: const Icon(
        Icons.chevron_right,
        color: AppTheme.textSecondary,
        size: 20,
      ),
      onTap: () {},
    );
  }
}
