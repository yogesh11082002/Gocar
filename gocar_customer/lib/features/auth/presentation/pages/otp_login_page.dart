import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:gocar_customer/features/auth/presentation/pages/otp_verification_page.dart';

class OtpLoginPage extends StatelessWidget {
  const OtpLoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        automaticallyImplyLeading: false, // Custom status bar in design
        toolbarHeight: 0, // Hiding default app bar to use body for full control or SafeArea
      ),
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            return SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 12.0),
              child: ConstrainedBox(
                constraints: BoxConstraints(minHeight: constraints.maxHeight),
                child: IntrinsicHeight(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Status Bar Placeholder
                      const Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text('9:41', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: Colors.black)),
                          Row(
                            children: [
                              Icon(Icons.signal_cellular_alt, size: 18, color: Colors.black),
                              SizedBox(width: 4),
                              Icon(Icons.wifi, size: 18, color: Colors.black),
                              SizedBox(width: 4),
                              Icon(Icons.battery_full, size: 18, color: Colors.black),
                            ],
                          ),
                        ],
                      ),
                      
                      const SizedBox(height: 48),
                      
                      // Header
                      Center(
                        child: Column(
                          children: [
                            Container(
                              width: 80,
                              height: 80,
                              decoration: BoxDecoration(
                                color: const Color(0xFFEFF6FF), // blue-100
                                borderRadius: BorderRadius.circular(20),
                              ),
                              child: const Center(
                                child: Icon(Icons.local_car_wash, color: Color(0xFF2563EB), size: 40), // blue-600
                              ),
                            ),
                            const SizedBox(height: 24),
                            Text(
                              'Welcome Back',
                              style: GoogleFonts.inter(
                                fontSize: 24,
                                fontWeight: FontWeight.bold,
                                color: const Color(0xFF111827), // gray-900
                              ),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              'Enter your mobile number to access car cleaning services.',
                              textAlign: TextAlign.center,
                              style: GoogleFonts.inter(
                                fontSize: 14,
                                color: const Color(0xFF6B7280), // gray-500
                              ),
                            ),
                          ],
                        ),
                      ),
        
                      const SizedBox(height: 48),
        
                      // Form
                      Text(
                        'Mobile Number',
                        style: GoogleFonts.inter(
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                          color: const Color(0xFF374151), // gray-700
                        ),
                      ),
                      const SizedBox(height: 8),
                      Container(
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: const Color(0xFFE5E7EB)),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.05),
                              blurRadius: 2,
                              offset: const Offset(0, 1),
                            ),
                          ],
                        ),
                        child: Row(
                          children: [
                            Padding(
                              padding: const EdgeInsets.only(left: 16, right: 12, top: 16, bottom: 16),
                              child: Row(
                                children: [
                                  Text(
                                    '+91',
                                    style: GoogleFonts.inter(
                                      fontSize: 16,
                                      fontWeight: FontWeight.w500,
                                      color: const Color(0xFF6B7280),
                                    ),
                                  ),
                                  Container(
                                    margin: const EdgeInsets.symmetric(horizontal: 8),
                                    width: 1,
                                    height: 16,
                                    color: const Color(0xFFD1D5DB),
                                  ),
                                ],
                              ),
                            ),
                            Expanded(
                              child: TextField(
                                keyboardType: TextInputType.phone,
                                maxLength: 10,
                                inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                                style: GoogleFonts.inter(
                                  fontSize: 18,
                                  color: const Color(0xFF111827),
                                ),
                                decoration: InputDecoration(
                                  hintText: '98765 43210',
                                  hintStyle: GoogleFonts.inter(color: const Color(0xFF9CA3AF)),
                                  border: InputBorder.none,
                                  counterText: '',
                                  contentPadding: const EdgeInsets.symmetric(vertical: 16),
                                  filled: false,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
        
                      const SizedBox(height: 24),
        
                      ElevatedButton(
                        onPressed: () {
                           Navigator.push(context, MaterialPageRoute(builder: (_) => const OtpVerificationPage(mobileNumber: '9876543210')));
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF2563EB), // blue-600
                          foregroundColor: Colors.white,
                          minimumSize: const Size(double.infinity, 56),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                          elevation: 4,
                          shadowColor: const Color(0xFF2563EB).withOpacity(0.3),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              'Send OTP',
                              style: GoogleFonts.inter(fontSize: 16, fontWeight: FontWeight.w600),
                            ),
                            const SizedBox(width: 8),
                            const Icon(Icons.arrow_forward, size: 20),
                          ],
                        ),
                      ),
        
                      const Spacer(),

                      // OR Divider
                      Row(
                        children: [
                          const Expanded(child: Divider(color: Color(0xFFE5E7EB))),
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 16),
                            child: Text(
                              'Or continue with',
                              style: GoogleFonts.inter(fontSize: 14, color: const Color(0xFF9CA3AF)),
                            ),
                          ),
                          const Expanded(child: Divider(color: Color(0xFFE5E7EB))),
                        ],
                      ),
                      
                      const SizedBox(height: 16),

                      // Social Login
                      Row(
                        children: [
                          Expanded(
                            child: _buildSocialButton(
                              'Google',
                              'https://lh3.googleusercontent.com/aida-public/AB6AXuDf4JQiHOZa7_y7Ku6otRQM8S4pUa_M7TaONGfr3qW6b-KMhDLeLfB7TE1tJv9V-GEkM8vFGavFFPtqadEiPesfUCD3D0WpIaJhu2pm7Kplp9WOZgcRwHB-maK5N-Pxi7a3rqlgoiK3DRfDTQYLMUpNyiPIyeyIMlA4CLhJVho4RNi672Gmffeh0-Hkny4MBFNeRrqFW_hx7824QnNYvOu9yQ1otLfAbAsOdof1KKzPomvfJCoF0bpTsrOjVrB_uDV_CQNTJ7ZWbDk',
                            ),
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: _buildSocialButton(
                              'Apple',
                              'https://lh3.googleusercontent.com/aida-public/AB6AXuAqFAzNdb-ly4oHxqLtvBWi_GfKZmpNOSRZvvvc4Z9Jpuu2Emv_HlubGLw7SokaHk-Zk6FQmgItteMpOn80mlQZnO7Yq4KpMvFo9fmOw8cnuedAgKqyvxTy4ryNY4LveQMw_aRZf50NnkyL3mpHIMcu0Z_xJLA3RCQKpiHggc8TBtrFs-n0cdenoNUl6uWZZEBh7xBGHNgwcf07UJn4GEFqkOxpxjyb_JBwN7oeDbUDyxTgFKPPVPbqA-BsYhc4xFGRKOmVZc727LY',
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 24),
        
                      // Footer
                      Center(
                        child: Text.rich(
                          TextSpan(
                            text: 'By continuing, you agree to our ',
                            style: GoogleFonts.inter(fontSize: 12, color: const Color(0xFF9CA3AF)),
                            children: [
                              TextSpan(
                                text: 'Terms of Service',
                                style: GoogleFonts.inter(color: const Color(0xFF2563EB), fontWeight: FontWeight.w500),
                              ),
                              const TextSpan(text: ' & '),
                              TextSpan(
                                text: 'Privacy Policy',
                                style: GoogleFonts.inter(color: const Color(0xFF2563EB), fontWeight: FontWeight.w500),
                              ),
                            ],
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ),
                      const SizedBox(height: 16),
                    ],
                  ),
                ),
              ),
            );
          }
        ),
      ),
    );
  }

  Widget _buildSocialButton(String label, String iconUrl) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFE5E7EB)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.02),
            blurRadius: 2,
            offset: const Offset(0, 1),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Image.network(iconUrl, height: 20, width: 20),
          const SizedBox(width: 8),
          Text(
            label,
            style: GoogleFonts.inter(
              fontSize: 14,
              fontWeight: FontWeight.w500,
              color: const Color(0xFF374151),
            ),
          ),
        ],
      ),
    );
  }
}
