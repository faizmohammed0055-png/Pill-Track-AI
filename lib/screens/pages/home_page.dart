import 'package:flutter/material.dart';
import 'package:pill_track/navigation/app_routes.dart';

class PillTrackHomeScreen extends StatefulWidget {
  const PillTrackHomeScreen({super.key});

  @override
  State<PillTrackHomeScreen> createState() => _PillTrackHomeScreenState();
}

class _PillTrackHomeScreenState extends State<PillTrackHomeScreen> {
  static const Color _tealDark = Color(0xFF066B5B);
  static const Color _tealAccent = Color(0xFF0D7A68);
  static const Color _tealSoft = Color(0xFFD8EFE8);
  static const Color _amberCard = Color(0xFFFAF1DA);
  static const Color _amberBorder = Color(0xFFEBD7A5);
  static const Color _amberIcon = Color(0xFF9C4B09);
  static const Color _cardBorder = Color(0xFFE5ECE9);
  static const Color _textPrimary = Color(0xFF151C1A);
  static const Color _textSecondary = Color(0xFF5A6561);

  static const int _navIndex = 0;
  bool _lisinoprilTaken = false;

  final List<_ScheduleItem> _schedule = const [
    _ScheduleItem(
      name: 'Metformin 500mg',
      detail: '07:30 AM • 1 tablet with breakfast',
      badgeText: 'Taken',
      isTaken: true,
      badgeBg: Color(0xFFDDF3EB),
      badgeFg: Color(0xFF0D7A68),
      icon: Icons.medication_outlined,
    ),
    _ScheduleItem(
      name: 'Lisinopril 10mg',
      detail: '1 tablet • Before food',
      badgeText: '08:00 AM',
      isTaken: false,
      badgeBg: Color(0xFFD8EFE8),
      badgeFg: Color(0xFF0A6F5E),
      icon: Icons.vaccines_outlined,
    ),
    _ScheduleItem(
      name: 'Atorvastatin 20mg',
      detail: '1 tablet • After dinner',
      badgeText: '09:00 PM',
      isTaken: false,
      badgeBg: Color(0xFFECEFED),
      badgeFg: Color(0xFF4B5552),
      icon: Icons.medication_liquid_outlined,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        bottom: false,
        child: ListView(
          padding: const EdgeInsets.fromLTRB(18, 12, 18, 110),
          children: [
            _buildHeader(context),
            const SizedBox(height: 18),
            _buildNextReminderCard(),
            const SizedBox(height: 16),
            _buildMetricsRow(),
            const SizedBox(height: 22),
            const Text(
              'Quick Actions',
              style: TextStyle(
                fontSize: 19,
                fontWeight: FontWeight.w700,
                color: _textPrimary,
              ),
            ),
            const SizedBox(height: 12),
            _buildQuickActions(context),
            const SizedBox(height: 24),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  "Today's Schedule",
                  style: TextStyle(
                    fontSize: 19,
                    fontWeight: FontWeight.w700,
                    color: _textPrimary,
                  ),
                ),
                TextButton(
                  onPressed: () =>
                      Navigator.pushNamed(context, AppRoutes.reminders),
                  style: TextButton.styleFrom(
                    padding: EdgeInsets.zero,
                    minimumSize: Size.zero,
                    tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                  ),
                  child: const Text(
                    'See all',
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                      color: _tealDark,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            ..._schedule.map(
              (item) => Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: _ScheduleCard(item: item),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: _buildBottomBar(),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 52,
          height: 52,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(color: _tealAccent, width: 2),
            color: const Color(0xFFDCE7E3),
          ),
          child: const ClipOval(
            child: Icon(Icons.person, color: _tealDark, size: 30),
          ),
        ),
        const SizedBox(width: 12),
        const Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Good morning,',
              style: TextStyle(fontSize: 15, color: _textSecondary),
            ),
            Text(
              'Eleanor',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.w700,
                color: _textPrimary,
                height: 1.1,
              ),
            ),
          ],
        ),
        const Spacer(),
        Stack(
          clipBehavior: Clip.none,
          children: [
            Container(
              width: 48,
              height: 48,
              decoration: BoxDecoration(
                color: Colors.white,
                shape: BoxShape.circle,
                border: Border.all(color: _cardBorder),
              ),
              child: IconButton(
                onPressed: () =>
                    Navigator.pushNamed(context, AppRoutes.notifications),
                icon: const Icon(
                  Icons.notifications_none_rounded,
                  color: _textPrimary,
                ),
              ),
            ),
            Positioned(
              top: 8,
              right: 10,
              child: Container(
                width: 10,
                height: 10,
                decoration: const BoxDecoration(
                  color: Color(0xFFD92D20),
                  shape: BoxShape.circle,
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildNextReminderCard() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [_tealDark, Color(0xFF077B69)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(26),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'NEXT REMINDER',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        letterSpacing: 1.1,
                        color: Color(0xFFB7E3D7),
                      ),
                    ),
                    SizedBox(height: 6),
                    Text(
                      'Lisinopril 10mg',
                      style: TextStyle(
                        fontSize: 27,
                        fontWeight: FontWeight.w700,
                        color: Colors.white,
                      ),
                    ),
                    SizedBox(height: 4),
                    Text(
                      '1 tablet • Before breakfast',
                      style: TextStyle(fontSize: 16, color: Color(0xFFD8EFE8)),
                    ),
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 10,
                ),
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.14),
                  borderRadius: BorderRadius.circular(18),
                ),
                child: const Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      'In',
                      style: TextStyle(fontSize: 12, color: Color(0xFFD8EFE8)),
                    ),
                    Text(
                      '01h 18m',
                      style: TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.w700,
                        color: Colors.white,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          Row(
            children: [
              Expanded(
                child: SizedBox(
                  height: 48,
                  child: FilledButton.icon(
                    onPressed: () {
                      setState(() => _lisinoprilTaken = !_lisinoprilTaken);
                    },
                    style: FilledButton.styleFrom(
                      backgroundColor: Colors.white,
                      foregroundColor: _tealDark,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                    ),
                    icon: Icon(
                      _lisinoprilTaken
                          ? Icons.check_circle
                          : Icons.check_circle_outline,
                      size: 20,
                    ),
                    label: Text(
                      _lisinoprilTaken ? 'Taken' : 'Mark as Taken',
                      style: const TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: SizedBox(
                  height: 48,
                  child: FilledButton.icon(
                    onPressed: () =>
                        Navigator.pushNamed(context, AppRoutes.reminders),
                    style: FilledButton.styleFrom(
                      backgroundColor: Colors.white.withValues(alpha: 0.16),
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                    ),
                    icon: const Icon(Icons.alarm, size: 20),
                    label: const Text(
                      'View All',
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildMetricsRow() {
    return Row(
      children: [
        Expanded(
          child: _MetricCard(
            icon: Icons.assignment_outlined,
            iconBg: _tealSoft,
            iconColor: _tealDark,
            value: '6',
            label: 'Active Medicines',
            bgColor: Colors.white,
            borderColor: _cardBorder,
            valueColor: _textPrimary,
            labelColor: _textSecondary,
            onTap: () => Navigator.pushNamed(context, AppRoutes.medicines),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: _MetricCard(
            icon: Icons.event_busy_outlined,
            iconBg: _amberIcon,
            iconColor: Colors.white,
            value: '2 Soon',
            label: 'Expiring in 5d',
            bgColor: _amberCard,
            borderColor: _amberBorder,
            valueColor: _amberIcon,
            labelColor: _amberIcon,
            onTap: () => Navigator.pushNamed(context, AppRoutes.expiryTracking),
          ),
        ),
      ],
    );
  }

  Widget _buildQuickActions(BuildContext context) {
    const actions = [
      ('Add Med', Icons.add_circle_outline, AppRoutes.addMedicine),
      ('AI Scan', Icons.qr_code_scanner, AppRoutes.scanner),
      ('Stock', Icons.inventory_2_outlined, AppRoutes.stockManagement),
      ('Reports', Icons.bar_chart_rounded, AppRoutes.historyReports),
    ];

    return Row(
      children: List.generate(actions.length, (index) {
        final (label, icon, route) = actions[index];
        return Expanded(
          child: Container(
            margin: EdgeInsets.only(
              right: index == actions.length - 1 ? 0 : 10,
            ),
            padding: const EdgeInsets.symmetric(vertical: 14),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(18),
              border: Border.all(color: _cardBorder),
            ),
            child: InkWell(
              onTap: () => Navigator.pushNamed(context, route),
              borderRadius: BorderRadius.circular(18),
              child: Column(
                children: [
                  Container(
                    width: 46,
                    height: 46,
                    decoration: const BoxDecoration(
                      color: _tealSoft,
                      shape: BoxShape.circle,
                    ),
                    child: Icon(icon, color: _tealDark, size: 22),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    label,
                    style: const TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                      color: _textPrimary,
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      }),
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
                icon: Icons.home_rounded,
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
                    boxShadow: [
                      BoxShadow(
                        color: _tealDark.withValues(alpha: 0.25),
                        blurRadius: 12,
                        offset: const Offset(0, 6),
                      ),
                    ],
                  ),
                  child: IconButton(
                    onPressed: () =>
                        Navigator.pushNamed(context, AppRoutes.scanner),
                    icon: const Icon(
                      Icons.qr_code_scanner,
                      color: Colors.white,
                      size: 28,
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
                icon: Icons.person_outline_rounded,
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

class _MetricCard extends StatelessWidget {
  final IconData icon;
  final Color iconBg;
  final Color iconColor;
  final String value;
  final String label;
  final Color bgColor;
  final Color borderColor;
  final Color valueColor;
  final Color labelColor;
  final VoidCallback onTap;

  const _MetricCard({
    required this.icon,
    required this.iconBg,
    required this.iconColor,
    required this.value,
    required this.label,
    required this.bgColor,
    required this.borderColor,
    required this.valueColor,
    required this.labelColor,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: bgColor,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(22),
        side: BorderSide(color: borderColor, width: 1.2),
      ),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(22),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(
                    width: 44,
                    height: 44,
                    decoration: BoxDecoration(
                      color: iconBg,
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: Icon(icon, color: iconColor, size: 22),
                  ),
                  Icon(Icons.chevron_right, color: labelColor),
                ],
              ),
              const SizedBox(height: 16),
              Text(
                value,
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.w700,
                  color: valueColor,
                ),
              ),
              const SizedBox(height: 2),
              Text(label, style: TextStyle(fontSize: 14, color: labelColor)),
            ],
          ),
        ),
      ),
    );
  }
}

class _ScheduleItem {
  final String name;
  final String detail;
  final String badgeText;
  final bool isTaken;
  final Color badgeBg;
  final Color badgeFg;
  final IconData icon;

  const _ScheduleItem({
    required this.name,
    required this.detail,
    required this.badgeText,
    required this.isTaken,
    required this.badgeBg,
    required this.badgeFg,
    required this.icon,
  });
}

class _ScheduleCard extends StatelessWidget {
  final _ScheduleItem item;

  const _ScheduleCard({required this.item});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: const Color(0xFFE5ECE9)),
      ),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(14),
            child: SizedBox(
              width: 60,
              height: 60,
              child: Container(
                color: const Color(0xFFEAF2EE),
                child: Icon(item.icon, color: const Color(0xFF0A6F5E)),
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item.name,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                    color: Color(0xFF151C1A),
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  item.detail,
                  style: const TextStyle(
                    fontSize: 13.5,
                    color: Color(0xFF5A6561),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
            decoration: BoxDecoration(
              color: item.badgeBg,
              borderRadius: BorderRadius.circular(999),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (item.isTaken) ...[
                  Icon(
                    Icons.check_circle_outline,
                    size: 14,
                    color: item.badgeFg,
                  ),
                  const SizedBox(width: 4),
                ],
                Text(
                  item.badgeText,
                  style: TextStyle(
                    fontSize: 12.5,
                    fontWeight: FontWeight.w600,
                    color: item.badgeFg,
                  ),
                ),
              ],
            ),
          ),
        ],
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
    final color = active ? const Color(0xFF0A6F5E) : const Color(0xFF5A6561);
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
