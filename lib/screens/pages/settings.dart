import 'package:flutter/material.dart';
import 'package:pill_track/navigation/app_routes.dart';

void main() {
  runApp(const PillTrackSettingsApp());
}

class PillTrackSettingsApp extends StatelessWidget {
  const PillTrackSettingsApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Pill Track - Settings',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: const Color(0xFFF6F9F8),
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF066B5B),
          primary: const Color(0xFF066B5B),
        ),
      ),
      home: const SettingsScreen(),
    );
  }
}

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  static const Color _tealDark = Color(0xFF066B5B);
  static const Color _tealSoft = Color(0xFFD5EFE7);
  static const Color _pillGray = Color(0xFFECEFED);
  static const Color _cardBorder = Color(0xFFE3EAE6);
  static const Color _dividerColor = Color(0xFFEDF2EF);
  static const Color _textPrimary = Color(0xFF151C1A);
  static const Color _textSecondary = Color(0xFF5A6561);
  static const Color _signOutBg = Color(0xFFFCE4E2);
  static const Color _signOutText = Color(0xFFB42318);

  bool _largeElderlyText = true;
  bool _voiceAnnouncements = true;
  bool _caregiverMissedSms = true;

  int _expiryAlertDays = 5;
  int _refillReminderDays = 5;
  int _snoozeMinutes = 15;

  Future<void> _selectOption({
    required String title,
    required List<int> values,
    required int current,
    required String Function(int) formatLabel,
    required ValueChanged<int> onSelected,
  }) async {
    final picked = await showModalBottomSheet<int>(
      context: context,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (context) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                title,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                  color: _textPrimary,
                ),
              ),
              const SizedBox(height: 8),
              ...values.map(
                (v) => ListTile(
                  title: Text(formatLabel(v)),
                  trailing: v == current
                      ? const Icon(Icons.check, color: _tealDark)
                      : null,
                  onTap: () => Navigator.pop(context, v),
                ),
              ),
            ],
          ),
        ),
      ),
    );
    if (picked != null) {
      onSelected(picked);
    }
  }

  @override
  Widget build(BuildContext context) {
    final double scale = _largeElderlyText ? 1.06 : 1.0;

    return Scaffold(
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(18, 18, 18, 32),
          children: [
            _buildHeader(context, scale),
            const SizedBox(height: 22),
            _buildSectionCard(
              title: 'Accessibility',
              scale: scale,
              children: [
                _CheckboxRow(
                  title: 'Large Elderly-Friendly Text',
                  subtitle: 'High contrast & enlarged tap targets',
                  value: _largeElderlyText,
                  scale: scale,
                  onChanged: (val) => setState(() => _largeElderlyText = val),
                ),
                const Divider(height: 24, thickness: 1, color: _dividerColor),
                _CheckboxRow(
                  title: 'Voice Dose Announcements',
                  subtitle: 'Speak medicine name at reminder time',
                  value: _voiceAnnouncements,
                  scale: scale,
                  onChanged: (val) => setState(() => _voiceAnnouncements = val),
                ),
              ],
            ),
            const SizedBox(height: 18),
            _buildSectionCard(
              title: 'Reminders & Alerts',
              scale: scale,
              children: [
                _PillValueRow(
                  title: 'Expiry Alert Window',
                  pillText: '$_expiryAlertDays Days Before',
                  pillBg: _tealSoft,
                  pillFg: _tealDark,
                  scale: scale,
                  onTap: () => _selectOption(
                    title: 'Expiry Alert Window',
                    values: const [3, 5, 7, 14],
                    current: _expiryAlertDays,
                    formatLabel: (v) => '$v Days Before',
                    onSelected: (v) => setState(() => _expiryAlertDays = v),
                  ),
                ),
                const Divider(height: 22, thickness: 1, color: _dividerColor),
                _PillValueRow(
                  title: 'Stock Refill Remainder',
                  pillText: '$_refillReminderDays Days Before',
                  pillBg: _tealSoft,
                  pillFg: _tealDark,
                  scale: scale,
                  onTap: () => _selectOption(
                    title: 'Stock Refill Remainder',
                    values: const [3, 5, 7, 10],
                    current: _refillReminderDays,
                    formatLabel: (v) => '$v Days Before',
                    onSelected: (v) => setState(() => _refillReminderDays = v),
                  ),
                ),
                const Divider(height: 22, thickness: 1, color: _dividerColor),
                _PillValueRow(
                  title: 'Default Snooze Duration',
                  pillText: '$_snoozeMinutes Minutes',
                  pillBg: _pillGray,
                  pillFg: _textPrimary,
                  scale: scale,
                  onTap: () => _selectOption(
                    title: 'Default Snooze Duration',
                    values: const [5, 10, 15, 30],
                    current: _snoozeMinutes,
                    formatLabel: (v) => '$v Minutes',
                    onSelected: (v) => setState(() => _snoozeMinutes = v),
                  ),
                ),
                const Divider(height: 22, thickness: 1, color: _dividerColor),
                _CheckboxRow(
                  title: 'Caregiver Missed-Dose SMS',
                  subtitle: 'Notify Sarah Vance after 60 mins',
                  value: _caregiverMissedSms,
                  scale: scale,
                  onChanged: (val) => setState(() => _caregiverMissedSms = val),
                ),
              ],
            ),
            const SizedBox(height: 18),
            _buildSectionCard(
              title: 'Account',
              scale: scale,
              children: [
                SizedBox(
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
                        borderRadius: BorderRadius.circular(18),
                      ),
                    ),
                    icon: const Icon(Icons.logout_rounded, size: 22),
                    label: Text(
                      'Sign Out',
                      style: TextStyle(
                        fontSize: 18 * scale,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context, double scale) {
    return Row(
      children: [
        Container(
          width: 54,
          height: 54,
          decoration: BoxDecoration(
            color: Colors.white,
            shape: BoxShape.circle,
            border: Border.all(color: _cardBorder, width: 1.2),
          ),
          child: IconButton(
            onPressed: () => Navigator.maybePop(context),
            icon: const Icon(Icons.arrow_back, color: _textPrimary, size: 23),
          ),
        ),
        const SizedBox(width: 16),
        Text(
          'Settings',
          style: TextStyle(
            fontSize: 27 * scale,
            fontWeight: FontWeight.w700,
            color: _textPrimary,
            letterSpacing: -0.3,
          ),
        ),
      ],
    );
  }

  Widget _buildSectionCard({
    required String title,
    required double scale,
    required List<Widget> children,
  }) {
    return Container(
      padding: const EdgeInsets.fromLTRB(22, 22, 22, 22),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(28),
        border: Border.all(color: _cardBorder, width: 1.2),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: TextStyle(
              fontSize: 21 * scale,
              fontWeight: FontWeight.w700,
              color: _textPrimary,
              letterSpacing: -0.2,
            ),
          ),
          const SizedBox(height: 18),
          ...children,
        ],
      ),
    );
  }
}

class _CheckboxRow extends StatelessWidget {
  final String title;
  final String subtitle;
  final bool value;
  final double scale;
  final ValueChanged<bool> onChanged;

  const _CheckboxRow({
    required this.title,
    required this.subtitle,
    required this.value,
    required this.scale,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () => onChanged(!value),
      borderRadius: BorderRadius.circular(12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 18.5 * scale,
                    fontWeight: FontWeight.w600,
                    color: const Color(0xFF151C1A),
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  subtitle,
                  style: TextStyle(
                    fontSize: 15.5 * scale,
                    color: const Color(0xFF5A6561),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 14),
          SizedBox(
            width: 34,
            height: 34,
            child: Transform.scale(
              scale: 1.25,
              child: Checkbox(
                value: value,
                activeColor: const Color(0xFF066B5B),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(6),
                ),
                onChanged: (next) => onChanged(next ?? false),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _PillValueRow extends StatelessWidget {
  final String title;
  final String pillText;
  final Color pillBg;
  final Color pillFg;
  final double scale;
  final VoidCallback onTap;

  const _PillValueRow({
    required this.title,
    required this.pillText,
    required this.pillBg,
    required this.pillFg,
    required this.scale,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 4),
        child: Row(
          children: [
            Expanded(
              child: Text(
                title,
                style: TextStyle(
                  fontSize: 18 * scale,
                  fontWeight: FontWeight.w500,
                  color: const Color(0xFF151C1A),
                ),
              ),
            ),
            const SizedBox(width: 12),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 9),
              decoration: BoxDecoration(
                color: pillBg,
                borderRadius: BorderRadius.circular(999),
              ),
              child: Text(
                pillText,
                style: TextStyle(
                  fontFamily: 'monospace',
                  fontSize: 15 * scale,
                  fontWeight: FontWeight.w700,
                  color: pillFg,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
