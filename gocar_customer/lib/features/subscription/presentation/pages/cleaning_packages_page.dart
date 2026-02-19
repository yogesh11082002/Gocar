import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:gocar_customer/features/subscription/presentation/pages/subscription_payment_page.dart';

class CleaningPackagesPage extends StatelessWidget {
  const CleaningPackagesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, color: Color(0xFF475569), size: 20),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          'Cleaning Packages',
          style: GoogleFonts.inter(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: const Color(0xFF0F172A),
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.help_outline, color: Color(0xFF475569)),
            onPressed: () {},
          ),
        ],
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(1),
          child: Container(color: const Color(0xFFE2E8F0), height: 1),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Choose your plan',
              style: GoogleFonts.inter(fontSize: 24, fontWeight: FontWeight.bold, color: const Color(0xFF0F172A)),
            ),
            const SizedBox(height: 4),
            Text(
              'Select the best cleaning subscription for your vehicle.',
              style: GoogleFonts.inter(fontSize: 14, color: const Color(0xFF64748B)),
            ),
            const SizedBox(height: 24),

            // Basic Plan
            _buildPlanCard(
              context: context,
              title: 'Monthly External',
              price: '\$29',
              subtitle: 'Perfect for keeping your car\'s exterior shining every day.',
              features: [
                {'text': 'Daily exterior dusting', 'check': true},
                {'text': 'Weekly water wash (External)', 'check': true},
                {'text': 'Tire dressing', 'check': true},
                {'text': 'Interior vacuuming', 'check': false},
              ],
              buttonText: 'Select Basic Plan',
              isPopular: false,
              color: Colors.white,
              textColor: const Color(0xFF0F172A),
              borderColor: const Color(0xFFF1F5F9),
            ),

            const SizedBox(height: 24),

            // Standard Plan (Highlighted)
            Stack(
              clipBehavior: Clip.none,
              children: [
                Container(
                  decoration: BoxDecoration(
                    boxShadow: [
                      BoxShadow(
                        color: const Color(0xFF4F46E5).withOpacity(0.3),
                        blurRadius: 20,
                        offset: const Offset(0, 10),
                      ),
                    ],
                  ),
                  child: _buildPlanCard(
                    context: context,
                    title: 'Internal + External',
                    price: '\$49',
                    subtitle: 'Complete care for both inside and outside of your vehicle.',
                    features: [
                      {'text': 'Daily exterior dusting', 'check': true},
                      {'text': 'Weekly water wash (Ext + Mats)', 'check': true},
                      {'text': 'Twice monthly interior vacuum', 'check': true},
                      {'text': 'Dashboard polishing', 'check': true},
                    ],
                    buttonText: 'Subscribe Now',
                    isPopular: true,
                    color: const Color(0xFF4F46E5),
                    textColor: Colors.white,
                    borderColor: const Color(0xFF4338CA),
                    badge: 'Standard',
                  ),
                ),
                Positioned(
                  top: 0,
                  right: 0,
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    decoration: const BoxDecoration(
                      color: Color(0xFF4338CA), // indigo-700
                      borderRadius: BorderRadius.only(
                        topRight: Radius.circular(24),
                        bottomLeft: Radius.circular(16),
                      ),
                    ),
                    child: Text(
                      'MOST POPULAR',
                      style: GoogleFonts.inter(
                        fontSize: 10,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                        letterSpacing: 0.5,
                      ),
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 24),

            // Premium Plan
            _buildPlanCard(
              context: context,
              title: 'Premium Care',
              price: '\$79',
              subtitle: 'The ultimate VIP treatment for your luxury vehicle.',
              features: [
                {'text': 'Daily water wash (External)', 'check': true},
                {'text': 'Weekly deep interior cleaning', 'check': true},
                {'text': 'Wax polishing monthly', 'check': true},
                {'text': 'Priority service scheduling', 'check': true},
                {'text': 'Premium fragrance spray', 'check': true},
              ],
              buttonText: 'Get Premium',
              isPopular: false,
              color: const Color(0xFF0F172A), // slate-900
              textColor: Colors.white,
              borderColor: const Color(0xFF1E293B),
              badge: 'Premium',
              isPremium: true,
            ),
            
            const SizedBox(height: 24),
            
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: const Color(0xFFEFF6FF),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: const Color(0xFFDBEAFE)),
              ),
              child: Row(
                children: [
                  const Icon(Icons.info_outline, color: Color(0xFF2563EB), size: 20),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      'Prices may vary based on your apartment complex or society agreements. Final price will be calculated at checkout.',
                      style: GoogleFonts.inter(fontSize: 12, color: const Color(0xFF1E40AF), height: 1.4),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 80), // For bottom nav
          ],
        ),
      ),
      bottomNavigationBar: Container( // Simplified nav as requested in design
        decoration: const BoxDecoration(
          color: Colors.white,
          border: Border(top: BorderSide(color: Color(0xFFE2E8F0))),
        ),
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
        child: SafeArea(
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _buildNavItem(Icons.home_outlined, 'Home', false),
              _buildNavItem(Icons.stars, 'Plans', true),
              _buildNavItem(Icons.calendar_month_outlined, 'Bookings', false),
              _buildNavItem(Icons.person_outline, 'Profile', false),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildPlanCard({
    required BuildContext context,
    required String title,
    required String price,
    required String subtitle,
    required List<Map<String, dynamic>> features,
    required String buttonText,
    required bool isPopular,
    required Color color,
    required Color textColor,
    required Color borderColor,
    String? badge,
    bool isPremium = false,
  }) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: borderColor),
        gradient: isPremium 
            ? const LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [Color(0xFF0F172A), Color(0xFF1E293B)],
              ) 
            : null,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (badge != null || !isPopular)
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(
                      color: isPopular 
                          ? Colors.white.withOpacity(0.2) 
                          : isPremium 
                              ? const Color(0xFFF59E0B).withOpacity(0.2) 
                              : const Color(0xFFF1F5F9),
                      borderRadius: BorderRadius.circular(100),
                      border: isPremium ? Border.all(color: const Color(0xFFF59E0B).withOpacity(0.2)) : null,
                    ),
                    child: Text(
                      badge ?? 'Basic',
                      style: GoogleFonts.inter(
                        fontSize: 10,
                        fontWeight: FontWeight.bold,
                        color: isPopular 
                            ? Colors.white 
                            : isPremium 
                                ? const Color(0xFFFBBF24) 
                                : const Color(0xFF475569),
                        letterSpacing: 0.5,
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    title,
                    style: GoogleFonts.inter(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: textColor,
                    ),
                  ),
                ],
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    price,
                    style: GoogleFonts.inter(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: isPremium ? const Color(0xFFFBBF24) : (isPopular ? Colors.white : const Color(0xFF4F46E5)),
                    ),
                  ),
                  Text(
                    '/month',
                    style: GoogleFonts.inter(
                      fontSize: 12,
                      color: isPopular ? const Color(0xFFC7D2FE) : const Color(0xFF94A3B8),
                    ),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 16),
          Text(
            subtitle,
            style: GoogleFonts.inter(
              fontSize: 14,
              color: isPopular ? const Color(0xFFE0E7FF) : const Color(0xFF64748B),
              height: 1.5,
            ),
          ),
          const SizedBox(height: 24),
          Column(
            children: features.map((feature) {
              final isChecked = feature['check'] as bool;
              return Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: Row(
                  children: [
                    Icon(
                      isChecked ? Icons.check_circle : Icons.cancel,
                      size: 20,
                      color: isChecked 
                          ? (isPopular ? const Color(0xFF67E8F9) : (isPremium ? const Color(0xFFFBBF24) : const Color(0xFF22C55E)))
                          : const Color(0xFF94A3B8),
                    ),
                    const SizedBox(height: 12),
                    Text(
                      feature['text'],
                      style: GoogleFonts.inter(
                        fontSize: 14,
                        color: isChecked 
                            ? (isPopular ? Colors.white : (isPremium ? const Color(0xFFE2E8F0) : const Color(0xFF334155)))
                            : const Color(0xFF94A3B8),
                      ),
                    ),
                  ],
                ),
              );
            }).toList(),
          ),
          const SizedBox(height: 24),
          ElevatedButton(
            onPressed: () {
               Navigator.push(context, MaterialPageRoute(builder: (_) => const SubscriptionPaymentPage()));
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: isPopular 
                  ? Colors.white 
                  : isPremium 
                      ? const Color(0xFFF59E0B) 
                      : Colors.white,
              foregroundColor: isPopular 
                  ? const Color(0xFF4338CA) 
                  : isPremium 
                      ? Colors.black 
                      : const Color(0xFF4F46E5),
              side: isPremium || isPopular ? BorderSide.none : const BorderSide(color: Color(0xFF4F46E5)),
              minimumSize: const Size(double.infinity, 54),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
              elevation: isPopular || isPremium ? 4 : 0,
            ),
            child: Text(
              buttonText,
              style: GoogleFonts.inter(fontSize: 16, fontWeight: FontWeight.bold),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildNavItem(IconData icon, String label, bool isSelected) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, color: isSelected ? const Color(0xFF4F46E5) : const Color(0xFF94A3B8), size: 26),
        const SizedBox(height: 4),
        Text(
          label,
          style: GoogleFonts.inter(
            fontSize: 10,
            fontWeight: FontWeight.w500,
            color: isSelected ? const Color(0xFF4F46E5) : const Color(0xFF94A3B8),
          ),
        ),
      ],
    );
  }
}
