import 'package:flutter/material.dart';

void main() {
  runApp(const PillTrackRemindersApp());
}

class PillTrackRemindersApp extends StatelessWidget {
  const PillTrackRemindersApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Pill Track - Medicine Reminders',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: const Color(0xFFF6F9F8),
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF066B5B),
          primary: const Color(0xFF066B5B),
        ),
      ),
      home: const MedicineRemindersScreen(),
    );
  }
}

enum ReminderStatus { dueNow, snoozed, taken, missed }

class ReminderItem {
  final String id;
  final String name;
  final String subtitle;
  final ReminderStatus status;
  final String badgeText;

  const ReminderItem({
    required this.id,
    required this.name,
    required this.subtitle,
    required this.status,
    required this.badgeText,
  });

  ReminderItem copyWith({
    ReminderStatus? status,
    String? subtitle,
    String? badgeText,
  }) {
    return ReminderItem(
      id: id,
      name: name,
      subtitle: subtitle ?? this.subtitle,
      status: status ?? this.status,
      badgeText: badgeText ?? this.badgeText,
    );
  }
}

class MedicineRemindersScreen extends StatefulWidget {
  const MedicineRemindersScreen({super.key});

  @override
  State<MedicineRemindersScreen> createState() =>
      _MedicineRemindersScreenState();
}

class _MedicineRemindersScreenState extends State<MedicineRemindersScreen> {
  static const Color _tealDark = Color(0xFF066B5B);
  static const Color _tealSoft = Color(0xFFD2EFE6);
  static const Color _cardBorder = Color(0xFFE3EAE6);
  static const Color _textPrimary = Color(0xFF151C1A);
  static const Color _textSecondary = Color(0xFF5A6561);
  static const Color _amberBg = Color(0xFFFAF1DA);
  static const Color _amberBorder = Color(0xFFE2C388);
  static const Color _amberText = Color(0xFF8F4707);
  static const Color _greenBg = Color(0xFFDCF5E7);
  static const Color _greenText = Color(0xFF0E7A48);
  static const Color _redBg = Color(0xFFFDE5E3);
  static const Color _redBorder = Color(0xFFE5A9A4);
  static const Color _redText = Color(0xFFB42318);

  List<ReminderItem> _reminders = [
    const ReminderItem(
      id: 'lisinopril',
      name: 'Lisinopril 10mg',
      subtitle: '08:00 AM • 1 tablet before food',
      status: ReminderStatus.dueNow,
      badgeText: 'Due Now',
    ),
    const ReminderItem(
      id: 'vitd',
      name: 'Vitamin D3 2000 IU',
      subtitle: 'Snoozed until 08:30 AM',
      status: ReminderStatus.snoozed,
      badgeText: 'Snoozed',
    ),
    const ReminderItem(
      id: 'metformin',
      name: 'Metformin 500mg',
      subtitle: 'Taken at 07:32 AM',
      status: ReminderStatus.taken,
      badgeText: 'Taken',
    ),
    const ReminderItem(
      id: 'atorvastatin',
      name: 'Atorvastatin 20mg',
      subtitle: 'Yesterday 09:00 PM',
      status: ReminderStatus.missed,
      badgeText: 'Missed',
    ),
  ];

  void _updateStatus(String id, ReminderStatus nextStatus) {
    setState(() {
      _reminders = _reminders.map((item) {
        if (item.id != id) return item;
        switch (nextStatus) {
          case ReminderStatus.taken:
            return item.copyWith(
              status: nextStatus,
              badgeText: 'Taken',
              subtitle: 'Taken just now',
            );
          case ReminderStatus.snoozed:
            return item.copyWith(
              status: nextStatus,
              badgeText: 'Snoozed',
              subtitle: 'Snoozed for 15 min',
            );
          case ReminderStatus.missed:
            return item.copyWith(
              status: nextStatus,
              badgeText: 'Missed',
              subtitle: 'Marked as missed',
            );
          case ReminderStatus.dueNow:
            return item.copyWith(status: nextStatus, badgeText: 'Due Now');
        }
      }).toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(18, 16, 18, 28),
          children: [
            _buildHeader(context),
            const SizedBox(height: 22),
            ..._reminders.map(
              (item) => Padding(
                padding: const EdgeInsets.only(bottom: 16),
                child: _buildReminderCard(item),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 52,
          height: 52,
          decoration: BoxDecoration(
            color: Colors.white,
            shape: BoxShape.circle,
            border: Border.all(color: _cardBorder),
          ),
          child: IconButton(
            onPressed: () => Navigator.maybePop(context),
            icon: const Icon(Icons.arrow_back, color: _textPrimary, size: 22),
          ),
        ),
        const SizedBox(width: 16),
        const Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Medicine Reminders',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.w700,
                color: _textPrimary,
                letterSpacing: -0.3,
              ),
            ),
            SizedBox(height: 2),
            Text(
              'Today • Tuesday, Dec 1',
              style: TextStyle(fontSize: 15.5, color: _textSecondary),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildReminderCard(ReminderItem item) {
    final bool isDue = item.status == ReminderStatus.dueNow;

    Color borderColor = _cardBorder;
    double borderWidth = 1.1;
    switch (item.status) {
      case ReminderStatus.dueNow:
        borderColor = _tealDark;
        borderWidth = 2.0;
      case ReminderStatus.snoozed:
        borderColor = _amberBorder;
        borderWidth = 1.3;
      case ReminderStatus.taken:
        borderColor = _cardBorder;
        borderWidth = 1.2;
      case ReminderStatus.missed:
        borderColor = _redBorder;
        borderWidth = 1.3;
    }

    return Container(
      padding: EdgeInsets.fromLTRB(18, isDue ? 22 : 20, 18, isDue ? 22 : 20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(28),
        border: Border.all(color: borderColor, width: borderWidth),
      ),
      child: Column(
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Reserved slot for optional medicine thumbnail/icon
              const SizedBox(width: 72, height: 52),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      item.name,
                      style: const TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w700,
                        color: _textPrimary,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      item.subtitle,
                      style: TextStyle(
                        fontSize: 15.5,
                        color: item.status == ReminderStatus.missed
                            ? _redText
                            : _textSecondary,
                        height: 1.32,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 10),
              _StatusBadge(status: item.status, label: item.badgeText),
            ],
          ),
          if (isDue) ...[
            const SizedBox(height: 20),
            Row(
              children: [
                Expanded(
                  child: SizedBox(
                    height: 50,
                    child: FilledButton.icon(
                      onPressed: () =>
                          _updateStatus(item.id, ReminderStatus.taken),
                      style: FilledButton.styleFrom(
                        backgroundColor: _tealDark,
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                      ),
                      icon: const Icon(Icons.check_circle_outline, size: 19),
                      label: const Text(
                        'Taken',
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: SizedBox(
                    height: 50,
                    child: FilledButton.icon(
                      onPressed: () =>
                          _updateStatus(item.id, ReminderStatus.snoozed),
                      style: FilledButton.styleFrom(
                        backgroundColor: _amberBg,
                        foregroundColor: _amberText,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                      ),
                      icon: const Icon(Icons.snooze_rounded, size: 19),
                      label: const Text(
                        'Snooze',
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: SizedBox(
                    height: 50,
                    child: FilledButton.icon(
                      onPressed: () =>
                          _updateStatus(item.id, ReminderStatus.missed),
                      style: FilledButton.styleFrom(
                        backgroundColor: _redBg,
                        foregroundColor: _redText,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                      ),
                      icon: const Icon(Icons.close, size: 19),
                      label: const Text(
                        'Missed',
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ],
      ),
    );
  }
}

class _StatusBadge extends StatelessWidget {
  final ReminderStatus status;
  final String label;

  const _StatusBadge({required this.status, required this.label});

  @override
  Widget build(BuildContext context) {
    Color bg;
    Color fg;
    IconData? icon;

    switch (status) {
      case ReminderStatus.dueNow:
        bg = const Color(0xFFD2EFE6);
        fg = const Color(0xFF066B5B);
        icon = null;
      case ReminderStatus.snoozed:
        bg = const Color(0xFFFAF1DA);
        fg = const Color(0xFF8F4707);
        icon = Icons.snooze_rounded;
      case ReminderStatus.taken:
        bg = const Color(0xFFDCF5E7);
        fg = const Color(0xFF0E7A48);
        icon = Icons.check_circle_outline;
      case ReminderStatus.missed:
        bg = const Color(0xFFFDE5E3);
        fg = const Color(0xFFB42318);
        icon = Icons.error_outline;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(999),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (icon != null) ...[
            Icon(icon, size: 15, color: fg),
            const SizedBox(width: 5),
          ],
          Text(
            label,
            style: TextStyle(
              fontSize: 13.5,
              fontWeight: FontWeight.w700,
              color: fg,
            ),
          ),
        ],
      ),
    );
  }
}
