import 'package:flutter/material.dart';
import 'package:gocar_customer/core/theme/app_theme.dart';
import 'package:gocar_customer/features/home/presentation/pages/dashboard.dart';
import 'package:gocar_customer/features/cleaning/presentation/pages/cleaning_screen.dart';
import 'package:gocar_customer/features/booking/presentation/pages/bookings_screen.dart';
import 'package:gocar_customer/features/profile/presentation/pages/profile_screen.dart';
import 'package:google_nav_bar/google_nav_bar.dart';

class NavigationContainer extends StatefulWidget {
  const NavigationContainer({super.key});

  @override
  State<NavigationContainer> createState() => _NavigationContainerState();
}

class _NavigationContainerState extends State<NavigationContainer> {
  int _selectedIndex = 0;

  static const List<Widget> _pages = [
    CustomerDashboard(),
    CleaningScreen(),
    BookingsScreen(),
    ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _pages[_selectedIndex],
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          color: AppTheme.surface,
          border: Border(
            top: BorderSide(color: Colors.white.withOpacity(0.05)),
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 10),
            child: GNav(
              rippleColor: Colors.grey[800]!,
              hoverColor: Colors.grey[700]!,
              gap: 8,
              activeColor: AppTheme.primary,
              iconSize: 22,
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              duration: const Duration(milliseconds: 400),
              tabBackgroundColor: AppTheme.primary.withOpacity(0.1),
              color: AppTheme.textSecondary,
              tabs: const [
                GButton(icon: Icons.home_rounded, text: 'Home'),
                GButton(
                  icon: Icons.cleaning_services_rounded,
                  text: 'Cleaning',
                ),
                GButton(icon: Icons.calendar_month_rounded, text: 'Bookings'),
                GButton(icon: Icons.person_rounded, text: 'Profile'),
              ],
              selectedIndex: _selectedIndex,
              onTabChange: (index) {
                setState(() {
                  _selectedIndex = index;
                });
              },
            ),
          ),
        ),
      ),
    );
  }
}
