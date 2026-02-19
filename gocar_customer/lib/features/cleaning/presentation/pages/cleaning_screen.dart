import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:gocar_customer/core/theme/app_theme.dart';

class CleaningScreen extends StatelessWidget {
  const CleaningScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Car Cleaning'),
        actions: [
          Container(
            margin: const EdgeInsets.only(right: 16),
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
            decoration: BoxDecoration(
              color: AppTheme.primary.withOpacity(0.15),
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Row(
              children: [
                Icon(Icons.filter_list, size: 16, color: AppTheme.primary),
                SizedBox(width: 4),
                Text(
                  'Filter',
                  style: TextStyle(
                    color: AppTheme.primary,
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Subscription Summary
            _buildSubscriptionSummary(
              context,
            ).animate().fadeIn(duration: 500.ms),
            const SizedBox(height: 28),

            // Package Selection
            Text(
              'Available Packages',
              style: Theme.of(context).textTheme.titleLarge,
            ).animate().fadeIn(delay: 200.ms),
            const SizedBox(height: 16),
            _buildPackageCard(
              context,
              'Basic External',
              '₹499/mo',
              '20 washes',
              'External wash only',
              Icons.water_drop,
              const Color(0xFF42A5F5),
              false,
            ).animate().fadeIn(delay: 300.ms).slideX(begin: 0.1),
            const SizedBox(height: 12),
            _buildPackageCard(
              context,
              'Premium Complete',
              '₹999/mo',
              '30 washes',
              'Internal + External',
              Icons.auto_awesome,
              const Color(0xFFFFB300),
              true,
            ).animate().fadeIn(delay: 400.ms).slideX(begin: 0.1),
            const SizedBox(height: 12),
            _buildPackageCard(
              context,
              'Ultimate Care',
              '₹1,499/mo',
              '30 washes',
              'Complete + Detailing',
              Icons.diamond_outlined,
              const Color(0xFF7C4DFF),
              false,
            ).animate().fadeIn(delay: 500.ms).slideX(begin: 0.1),

            const SizedBox(height: 28),
            Text(
              'Cleaning History',
              style: Theme.of(context).textTheme.titleLarge,
            ).animate().fadeIn(delay: 600.ms),
            const SizedBox(height: 16),
            _buildHistoryItem(
              context,
              'External Wash',
              'Today, 07:45 AM',
              'Rajesh K.',
              true,
            ).animate().fadeIn(delay: 650.ms),
            _buildHistoryItem(
              context,
              'External Wash',
              'Yesterday, 07:30 AM',
              'Rajesh K.',
              true,
            ).animate().fadeIn(delay: 700.ms),
            _buildHistoryItem(
              context,
              'External Wash',
              'Feb 17, 07:50 AM',
              'Rajesh K.',
              false,
            ).animate().fadeIn(delay: 750.ms),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  Widget _buildSubscriptionSummary(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppTheme.surface,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: Colors.white.withOpacity(0.05)),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _statItem('Balance', '12', 'washes left'),
              Container(
                width: 1,
                height: 40,
                color: Colors.white.withOpacity(0.05),
              ),
              _statItem('Done', '18', 'completed'),
              Container(
                width: 1,
                height: 40,
                color: Colors.white.withOpacity(0.05),
              ),
              _statItem('Expiry', '15', 'days left'),
            ],
          ),
        ],
      ),
    );
  }

  Widget _statItem(String title, String value, String subtitle) {
    return Column(
      children: [
        Text(
          title,
          style: const TextStyle(color: AppTheme.textSecondary, fontSize: 12),
        ),
        const SizedBox(height: 6),
        Text(
          value,
          style: const TextStyle(
            fontSize: 28,
            fontWeight: FontWeight.bold,
            color: AppTheme.primary,
          ),
        ),
        const SizedBox(height: 2),
        Text(
          subtitle,
          style: const TextStyle(color: AppTheme.textSecondary, fontSize: 11),
        ),
      ],
    );
  }

  Widget _buildPackageCard(
    BuildContext context,
    String name,
    String price,
    String washes,
    String desc,
    IconData icon,
    Color color,
    bool isPopular,
  ) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppTheme.surface,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(
          color: isPopular
              ? color.withOpacity(0.4)
              : Colors.white.withOpacity(0.05),
          width: isPopular ? 1.5 : 1,
        ),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: color.withOpacity(0.15),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Icon(icon, color: color, size: 24),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text(
                      name,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 15,
                      ),
                    ),
                    if (isPopular) ...[
                      const SizedBox(width: 8),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 2,
                        ),
                        decoration: BoxDecoration(
                          color: color.withOpacity(0.2),
                          borderRadius: BorderRadius.circular(6),
                        ),
                        child: Text(
                          'POPULAR',
                          style: TextStyle(
                            color: color,
                            fontSize: 9,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ],
                ),
                const SizedBox(height: 4),
                Text(
                  '$washes • $desc',
                  style: const TextStyle(
                    color: AppTheme.textSecondary,
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                price,
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: color,
                  fontSize: 15,
                ),
              ),
              const SizedBox(height: 4),
              Icon(
                Icons.arrow_forward_ios,
                size: 12,
                color: Colors.white.withOpacity(0.3),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildHistoryItem(
    BuildContext context,
    String type,
    String time,
    String cleaner,
    bool completed,
  ) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppTheme.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.white.withOpacity(0.04)),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: (completed ? AppTheme.success : AppTheme.warning)
                  .withOpacity(0.15),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(
              completed ? Icons.check_circle : Icons.schedule,
              color: completed ? AppTheme.success : AppTheme.warning,
              size: 18,
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(type, style: const TextStyle(fontWeight: FontWeight.w600)),
                const SizedBox(height: 2),
                Text(
                  '$time • $cleaner',
                  style: const TextStyle(
                    color: AppTheme.textSecondary,
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),
          Text(
            completed ? 'Done' : 'Missed',
            style: TextStyle(
              color: completed ? AppTheme.success : AppTheme.warning,
              fontWeight: FontWeight.w600,
              fontSize: 13,
            ),
          ),
        ],
      ),
    );
  }
}
