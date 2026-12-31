import 'package:flutter/material.dart';
import 'package:pill_track/navigation/app_routes.dart';

void main() {
  runApp(const PillTrackNotificationsApp());
}

class PillTrackNotificationsApp extends StatelessWidget {
  const PillTrackNotificationsApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Pill Track - Notifications',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: const Color(0xFFF6F9F8),
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF066B5B),
          primary: const Color(0xFF066B5B),
        ),
      ),
      home: const NotificationsScreen(),
    );
  }
}

enum NotificationKind { expired, expiringSoon, refillNeeded, doseLogged }

class NotificationAlert {
  final String id;
  final String title;
  final String body;
  final String timestamp;
  final NotificationKind kind;
  final bool isUnread;

  const NotificationAlert({
    required this.id,
    required this.title,
    required this.body,
    required this.timestamp,
    required this.kind,
    this.isUnread = false,
  });

  NotificationAlert copyWith({bool? isUnread}) {
    return NotificationAlert(
      id: id,
      title: title,
      body: body,
      timestamp: timestamp,
      kind: kind,
      isUnread: isUnread ?? this.isUnread,
    );
  }
}

class NotificationsScreen extends StatefulWidget {
  const NotificationsScreen({super.key});

  @override
  State<NotificationsScreen> createState() => _NotificationsScreenState();
}

class _NotificationsScreenState extends State<NotificationsScreen> {
  static const Color _tealDark = Color(0xFF066B5B);
  static const Color _tealAccent = Color(0xFF0D7A68);
  static const Color _tealSoft = Color(0xFFD5EFE7);
  static const Color _cardBorder = Color(0xFFE3EAE6);
  static const Color _textPrimary = Color(0xFF151C1A);
  static const Color _textSecondary = Color(0xFF4F5A56);
  static const Color _redBg = Color(0xFFFDE5E3);
  static const Color _redBorder = Color(0xFFD67B75);
  static const Color _redDot = Color(0xFFC92A2A);
  static const Color _amberBg = Color(0xFFFAF1DA);
  static const Color _amberBorder = Color(0xFFE2C388);
  static const Color _amberDot = Color(0xFFB45309);
  static const Color _greenBg = Color(0xFFDCF5E7);
  static const Color _greenDot = Color(0xFF0E7A48);

  static const int _navIndex = 2;

  List<NotificationAlert> _alerts = [
    const NotificationAlert(
      id: 'exp-amox',
      title: 'Medicine Expired',
      body: 'Amoxicillin 500mg expired on Nov 28. Please dispose safely.',
      timestamp: '12m ago',
      kind: NotificationKind.expired,
      isUnread: true,
    ),
    const NotificationAlert(
      id: 'soon-ibu',
      title: 'Expiring in 3 Days',
      body: 'Ibuprofen 400mg expires Dec 04, 2026. Tap to review.',
      timestamp: '1h ago',
      kind: NotificationKind.expiringSoon,
      isUnread: true,
    ),
    const NotificationAlert(
      id: 'refill-lis',
      title: 'Refill Needed Soon',
      body: 'Lisinopril 10mg has 4 tablets remaining (4 days left).',
      timestamp: '3h ago',
      kind: NotificationKind.refillNeeded,
      isUnread: true,
    ),
    const NotificationAlert(
      id: 'logged-met',
      title: 'Morning Dose Logged',
      body: 'Metformin 500mg marked as taken at 07:32 AM.',
      timestamp: 'Today, 07:32 AM',
      kind: NotificationKind.doseLogged,
      isUnread: false,
    ),
  ];

  int get _unreadCount => _alerts.where((a) => a.isUnread).length;

  void _markAllRead() {
    setState(() {
      _alerts = _alerts.map((a) => a.copyWith(isUnread: false)).toList();
    });
  }

  void _markRead(String id) {
    setState(() {
      _alerts = _alerts
          .map((a) => a.id == id ? a.copyWith(isUnread: false) : a)
          .toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        bottom: false,
        child: ListView(
          padding: const EdgeInsets.fromLTRB(18, 22, 18, 112),
          children: [
            _buildHeader(),
            const SizedBox(height: 22),
            ..._alerts.map(
              (alert) => Padding(
                padding: const EdgeInsets.only(bottom: 16),
                child: _buildAlertCard(alert),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: _buildBottomBar(),
    );
  }

  Widget _buildHeader() {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Notifications',
                style: TextStyle(
                  fontSize: 32,
                  fontWeight: FontWeight.w700,
                  color: _textPrimary,
                  letterSpacing: -0.5,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                '$_unreadCount unread alerts',
                style: const TextStyle(fontSize: 16, color: _textSecondary),
              ),
            ],
          ),
        ),
        TextButton(
          onPressed: _unreadCount == 0 ? null : _markAllRead,
          child: const Text(
            'Mark all read',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: _tealDark,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildAlertCard(NotificationAlert alert) {
    Color borderColor = _cardBorder;
    double borderWidth = 1.1;
    Color iconBg = _greenBg;
    Color iconColor = _greenDot;
    IconData icon = Icons.check_circle_outline;
    Color dotColor = _tealDark;

    switch (alert.kind) {
      case NotificationKind.expired:
        borderColor = _redBorder;
        borderWidth = 1.6;
        iconBg = _redBg;
        iconColor = _redDot;
        icon = Icons.error_outline;
        dotColor = _redDot;
      case NotificationKind.expiringSoon:
        borderColor = _amberBorder;
        borderWidth = 1.4;
        iconBg = _amberBg;
        iconColor = _amberDot;
        icon = Icons.event_busy_outlined;
        dotColor = _amberDot;
      case NotificationKind.refillNeeded:
        borderColor = _cardBorder;
        borderWidth = 1.2;
        iconBg = _tealSoft;
        iconColor = _tealDark;
        icon = Icons.inventory_2_outlined;
        dotColor = _tealDark;
      case NotificationKind.doseLogged:
        borderColor = _cardBorder;
        borderWidth = 1.1;
        iconBg = _greenBg;
        iconColor = _greenDot;
        icon = Icons.check_circle_outline;
        dotColor = _greenDot;
    }

    return Material(
      color: Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(28),
        side: BorderSide(color: borderColor, width: borderWidth),
      ),
      child: InkWell(
        onTap: () => _markRead(alert.id),
        borderRadius: BorderRadius.circular(28),
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 60,
                height: 60,
                decoration: BoxDecoration(
                  color: iconBg,
                  shape: BoxShape.circle,
                ),
                child: Icon(icon, color: iconColor, size: 28),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Expanded(
                          child: Text(
                            alert.title,
                            style: const TextStyle(
                              fontSize: 19.5,
                              fontWeight: FontWeight.w700,
                              color: _textPrimary,
                            ),
                          ),
                        ),
                        if (alert.isUnread)
                          Container(
                            width: 12,
                            height: 12,
                            decoration: BoxDecoration(
                              color: dotColor,
                              shape: BoxShape.circle,
                            ),
                          ),
                      ],
                    ),
                    const SizedBox(height: 6),
                    Text(
                      alert.body,
                      style: const TextStyle(
                        fontSize: 15.5,
                        color: _textSecondary,
                        height: 1.38,
                      ),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      alert.timestamp,
                      style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: Color(0xFF6A7470),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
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
                icon: Icons.notifications_rounded,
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
