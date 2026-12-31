import 'package:flutter/material.dart';
import 'package:pill_track/navigation/app_routes.dart';

void main() {
  runApp(const PillTrackProfileApp());
}

class PillTrackProfileApp extends StatelessWidget {
  const PillTrackProfileApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Pill Track - Profile',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: const Color(0xFFF6F9F8),
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF066B5B),
          primary: const Color(0xFF066B5B),
        ),
      ),
      home: const ProfileScreen(),
    );
  }
}

class _ProfileMenuItem {
  final String title;
  final IconData icon;
  final Color iconBg;
  final Color iconColor;
  final VoidCallback onTap;

  const _ProfileMenuItem({
    required this.title,
    required this.icon,
    required this.iconBg,
    required this.iconColor,
    required this.onTap,
  });
}

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  static const Color _tealDark = Color(0xFF066B5B);
  static const Color _tealAccent = Color(0xFF0D7A68);
  static const Color _tealSoft = Color(0xFFD5EFE7);
  static const Color _amberBg = Color(0xFFFAF1DA);
  static const Color _amberIcon = Color(0xFF9C4B09);
  static const Color _neutralBg = Color(0xFFECEFED);
  static const Color _neutralIcon = Color(0xFF4B5552);
  static const Color _cardBorder = Color(0xFFE3EAE6);
  static const Color _textPrimary = Color(0xFF151C1A);
  static const Color _textSecondary = Color(0xFF5A6561);
  static const Color _signOutBg = Color(0xFFFCE4E2);
  static const Color _signOutText = Color(0xFFB42318);

  static const int _navIndex = 3;

  @override
  Widget build(BuildContext context) {
    final menuItems = [
      _ProfileMenuItem(
        title: 'History & Reports',
        icon: Icons.bar_chart_rounded,
        iconBg: _tealSoft,
        iconColor: _tealDark,
        onTap: () => Navigator.pushNamed(context, AppRoutes.historyReports),
      ),
      _ProfileMenuItem(
        title: 'Stock Management',
        icon: Icons.inventory_2_outlined,
        iconBg: _tealSoft,
        iconColor: _tealDark,
        onTap: () => Navigator.pushNamed(context, AppRoutes.stockManagement),
      ),
      _ProfileMenuItem(
        title: 'Expiry Tracking',
        icon: Icons.event_busy_outlined,
        iconBg: _amberBg,
        iconColor: _amberIcon,
        onTap: () => Navigator.pushNamed(context, AppRoutes.expiryTracking),
      ),
      _ProfileMenuItem(
        title: 'Purchase History',
        icon: Icons.receipt_long_outlined,
        iconBg: _tealSoft,
        iconColor: _tealDark,
        onTap: () => Navigator.pushNamed(context, AppRoutes.purchaseHistory),
      ),
      _ProfileMenuItem(
        title: 'App Settings',
        icon: Icons.tune_rounded,
        iconBg: _neutralBg,
        iconColor: _neutralIcon,
        onTap: () => Navigator.pushNamed(context, AppRoutes.settings),
      ),
    ];

    return Scaffold(
      body: SafeArea(
        bottom: false,
        child: ListView(
          padding: const EdgeInsets.fromLTRB(18, 28, 18, 112),
          children: [
            const Text(
              'Profile',
              style: TextStyle(
                fontSize: 32,
                fontWeight: FontWeight.w700,
                color: _textPrimary,
                letterSpacing: -0.5,
              ),
            ),
            const SizedBox(height: 22),
            _buildUserCard(),
            const SizedBox(height: 20),
            _buildMenuCard(menuItems),
            const SizedBox(height: 20),
            _buildSignOutButton(),
          ],
        ),
      ),
      bottomNavigationBar: _buildBottomBar(),
    );
  }

  Widget _buildUserCard() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(28),
        border: Border.all(color: _cardBorder, width: 1.2),
      ),
      child: Row(
        children: [
          Container(
            width: 84,
            height: 84,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: _tealDark, width: 2.2),
              color: _tealSoft,
            ),
            child: const ClipOval(
              child: Icon(Icons.person, color: _tealDark, size: 44),
            ),
          ),
          const SizedBox(width: 18),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Eleanor Vance',
                  style: TextStyle(
                    fontSize: 23,
                    fontWeight: FontWeight.w700,
                    color: _textPrimary,
                    letterSpacing: -0.3,
                  ),
                ),
                const SizedBox(height: 4),
                const Text(
                  'Age 68 • Caregiver: Sarah Vance',
                  style: TextStyle(fontSize: 15, color: _textSecondary),
                ),
                const SizedBox(height: 10),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 14,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: _tealSoft,
                    borderRadius: BorderRadius.circular(999),
                  ),
                  child: const Text(
                    '94% Adherence',
                    style: TextStyle(
                      fontSize: 13.5,
                      fontWeight: FontWeight.w700,
                      color: _tealDark,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMenuCard(List<_ProfileMenuItem> items) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(28),
        border: Border.all(color: _cardBorder, width: 1.2),
      ),
      child: Column(
        children: List.generate(items.length, (index) {
          final item = items[index];
          final isFirst = index == 0;
          final isLast = index == items.length - 1;

          return Column(
            children: [
              InkWell(
                onTap: item.onTap,
                borderRadius: BorderRadius.vertical(
                  top: isFirst ? const Radius.circular(28) : Radius.zero,
                  bottom: isLast ? const Radius.circular(28) : Radius.zero,
                ),
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 20,
                    vertical: 18,
                  ),
                  child: Row(
                    children: [
                      Container(
                        width: 52,
                        height: 52,
                        decoration: BoxDecoration(
                          color: item.iconBg,
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: Icon(item.icon, color: item.iconColor, size: 25),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Text(
                          item.title,
                          style: const TextStyle(
                            fontSize: 18.5,
                            fontWeight: FontWeight.w700,
                            color: _textPrimary,
                          ),
                        ),
                      ),
                      const Icon(
                        Icons.chevron_right_rounded,
                        color: Color(0xFF6B7571),
                        size: 24,
                      ),
                    ],
                  ),
                ),
              ),
              if (!isLast)
                const Divider(
                  height: 1,
                  thickness: 1,
                  color: Color(0xFFEDF2EF),
                ),
            ],
          );
        }),
      ),
    );
  }

  Widget _buildSignOutButton() {
    return SizedBox(
      width: double.infinity,
      height: 60,
      child: FilledButton.icon(
        onPressed: () => Navigator.pushNamedAndRemoveUntil(
          context,
          AppRoutes.welcome,
          (_) => false,
        ),
        style: FilledButton.styleFrom(
          backgroundColor: _signOutBg,
          foregroundColor: _signOutText,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
        ),
        icon: const Icon(Icons.logout_rounded, size: 22),
        label: const Text(
          'Sign Out',
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700),
        ),
      ),
    );
  }

  Widget _buildBottomBar() {
    return Container(
      decoration: const BoxDecoration(
        color: Colors.white,
        border: Border(top: BorderSide(color: _cardBorder)),
      ),
      child: SafeArea(
        top: false,
        child: SizedBox(
          height: 68,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _NavItem(
                icon: Icons.home_outlined,
                label: 'Home',
                active: _navIndex == 0,
                onTap: () =>
                    Navigator.pushReplacementNamed(context, AppRoutes.home),
              ),
              _NavItem(
                icon: Icons.medication_outlined,
                label: 'Medicines',
                active: _navIndex == 1,
                onTap: () => Navigator.pushReplacementNamed(
                  context,
                  AppRoutes.medicines,
                ),
              ),
              Transform.translate(
                offset: const Offset(0, -14),
                child: Container(
                  width: 60,
                  height: 60,
                  decoration: BoxDecoration(
                    color: _tealAccent,
                    shape: BoxShape.circle,
                    border: Border.all(color: Colors.white, width: 4),
                  ),
                  child: IconButton(
                    onPressed: () =>
                        Navigator.pushNamed(context, AppRoutes.scanner),
                    icon: const Icon(
                      Icons.qr_code_scanner,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
              _NavItem(
                icon: Icons.notifications_none_rounded,
                label: 'Alerts',
                active: _navIndex == 2,
                onTap: () => Navigator.pushReplacementNamed(
                  context,
                  AppRoutes.notifications,
                ),
              ),
              _NavItem(
                icon: Icons.person_rounded,
                label: 'Profile',
                active: _navIndex == 3,
                onTap: () =>
                    Navigator.pushReplacementNamed(context, AppRoutes.profile),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _NavItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool active;
  final VoidCallback onTap;

  const _NavItem({
    required this.icon,
    required this.label,
    required this.active,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final color = active ? const Color(0xFF066B5B) : const Color(0xFF5A6561);
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, color: color, size: 24),
            const SizedBox(height: 2),
            Text(
              label,
              style: TextStyle(
                fontSize: 12,
                fontWeight: active ? FontWeight.w700 : FontWeight.w500,
                color: color,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
