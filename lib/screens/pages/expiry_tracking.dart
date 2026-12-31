import 'package:flutter/material.dart';

void main() {
  runApp(const PillTrackExpiryApp());
}

class PillTrackExpiryApp extends StatelessWidget {
  const PillTrackExpiryApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Pill Track - Expiry Tracking',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: const Color(0xFFF6F9F8),
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF066B5B),
          primary: const Color(0xFF066B5B),
        ),
      ),
      home: const ExpiryTrackingScreen(),
    );
  }
}

enum ExpiryCategory { expired, expiringSoon, safe }

class ExpiryMedicineItem {
  final String id;
  final String name;
  final String dateSubtitle;
  final String badgeText;
  final ExpiryCategory category;
  final String? remainingText;
  final bool isDisposed;

  const ExpiryMedicineItem({
    required this.id,
    required this.name,
    required this.dateSubtitle,
    required this.badgeText,
    required this.category,
    this.remainingText,
    this.isDisposed = false,
  });

  ExpiryMedicineItem copyWith({bool? isDisposed, String? remainingText}) {
    return ExpiryMedicineItem(
      id: id,
      name: name,
      dateSubtitle: dateSubtitle,
      badgeText: badgeText,
      category: category,
      remainingText: remainingText ?? this.remainingText,
      isDisposed: isDisposed ?? this.isDisposed,
    );
  }
}

class ExpiryTrackingScreen extends StatefulWidget {
  const ExpiryTrackingScreen({super.key});

  @override
  State<ExpiryTrackingScreen> createState() => _ExpiryTrackingScreenState();
}

class _ExpiryTrackingScreenState extends State<ExpiryTrackingScreen> {
  static const Color _tealDark = Color(0xFF066B5B);
  static const Color _tealSoft = Color(0xFFD6EFE8);
  static const Color _tealBorder = Color(0xFFAAD8CB);
  static const Color _cardBorder = Color(0xFFE3EAE6);
  static const Color _textPrimary = Color(0xFF151C1A);
  static const Color _textSecondary = Color(0xFF5A6561);
  static const Color _amberBg = Color(0xFFFAF1DA);
  static const Color _amberBorder = Color(0xFFE2C388);
  static const Color _amberText = Color(0xFF9C4B09);
  static const Color _redBg = Color(0xFFFDF0EE);
  static const Color _redBorder = Color(0xFFC92A2A);
  static const Color _greenBg = Color(0xFFDFF5E8);
  static const Color _greenText = Color(0xFF0E7A48);

  List<ExpiryMedicineItem> _items = [
    const ExpiryMedicineItem(
      id: 'amoxicillin',
      name: 'Amoxicillin 500mg',
      dateSubtitle: 'Expired Nov 28, 2026 (3 days ago)',
      badgeText: 'EXPIRED',
      category: ExpiryCategory.expired,
      remainingText: '2 capsules remaining',
    ),
    const ExpiryMedicineItem(
      id: 'ibuprofen',
      name: 'Ibuprofen 400mg',
      dateSubtitle: 'Expires Dec 04, 2026',
      badgeText: '3 days left',
      category: ExpiryCategory.expiringSoon,
    ),
    const ExpiryMedicineItem(
      id: 'eyedrops',
      name: 'Lubricant Eye Drops',
      dateSubtitle: 'Expires Dec 05, 2026',
      badgeText: '4 days left',
      category: ExpiryCategory.expiringSoon,
    ),
    const ExpiryMedicineItem(
      id: 'metformin',
      name: 'Metformin 500mg',
      dateSubtitle: 'Expires Dec 18, 2026',
      badgeText: '17 days',
      category: ExpiryCategory.safe,
    ),
    const ExpiryMedicineItem(
      id: 'lisinopril',
      name: 'Lisinopril 10mg',
      dateSubtitle: 'Expires Mar 12, 2027',
      badgeText: 'Safe',
      category: ExpiryCategory.safe,
    ),
  ];

  void _markDisposed(String id) {
    setState(() {
      _items = _items.map((item) {
        if (item.id != id) return item;
        return item.copyWith(
          isDisposed: true,
          remainingText: 'Disposed safely',
        );
      }).toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    final expired = _items
        .where((e) => e.category == ExpiryCategory.expired && !e.isDisposed)
        .toList();
    final expiringSoon =
        _items.where((e) => e.category == ExpiryCategory.expiringSoon).toList();
    final safe =
        _items.where((e) => e.category == ExpiryCategory.safe).toList();

    return Scaffold(
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(18, 16, 18, 28),
          children: [
            _buildHeader(context),
            const SizedBox(height: 18),
            _buildAlertBanner(),
            if (expired.isNotEmpty) ...[
              const SizedBox(height: 22),
              _SectionHeader(
                icon: Icons.error_outline,
                iconColor: _redBorder,
                title: 'Expired — Do Not Use (${expired.length})',
                titleColor: _redBorder,
              ),
              const SizedBox(height: 12),
              ...expired.map((item) => Padding(
                    padding: const EdgeInsets.only(bottom: 14),
                    child: _buildExpiredCard(item),
                  )),
            ],
            const SizedBox(height: 10),
            _SectionHeader(
              icon: Icons.warning_amber_rounded,
              iconColor: _amberText,
              title: 'Expiring Within 5 Days (${expiringSoon.length})',
              titleColor: _amberText,
            ),
            const SizedBox(height: 12),
            ...expiringSoon.map((item) => Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: _buildStatusCard(item),
                )),
            const SizedBox(height: 12),
            Text(
              'Valid & Safe (${safe.length})',
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w700,
                color: _textSecondary,
              ),
            ),
            const SizedBox(height: 12),
            ...safe.map((item) => Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: _buildStatusCard(item),
                )),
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
              'Expiry Tracking',
              style: TextStyle(
                fontSize: 25,
                fontWeight: FontWeight.w700,
                color: _textPrimary,
                letterSpacing: -0.3,
              ),
            ),
            SizedBox(height: 2),
            Text(
              '5-day advance expiry alerts',
              style: TextStyle(fontSize: 15.5, color: _textSecondary),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildAlertBanner() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
      decoration: BoxDecoration(
        color: _tealSoft,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: _tealBorder, width: 1.2),
      ),
      child: Row(
        children: [
          const Icon(Icons.notifications_none_rounded,
              color: _tealDark, size: 26),
          const SizedBox(width: 14),
          Expanded(
            child: RichText(
              text: const TextSpan(
                style: TextStyle(
                  fontSize: 16,
                  color: _textPrimary,
                  height: 1.38,
                ),
                children: [
                  TextSpan(text: 'Automatic alerts trigger '),
                  TextSpan(
                    text: '5 days before expiry',
                    style: TextStyle(fontWeight: FontWeight.w700),
                  ),
                  TextSpan(text: '\nso you can replace medicines safely.'),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildExpiredCard(ExpiryMedicineItem item) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: _redBg,
        borderRadius: BorderRadius.circular(26),
        border: Border.all(color: _redBorder, width: 1.8),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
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
                      item.dateSubtitle,
                      style: const TextStyle(
                        fontFamily: 'monospace',
                        fontSize: 15,
                        color: _redBorder,
                        height: 1.35,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 10),
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
                decoration: BoxDecoration(
                  color: _redBorder,
                  borderRadius: BorderRadius.circular(999),
                ),
                child: Text(
                  item.badgeText,
                  style: const TextStyle(
                    fontSize: 12.5,
                    fontWeight: FontWeight.w700,
                    color: Colors.white,
                    letterSpacing: 0.4,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                item.remainingText ?? '',
                style: const TextStyle(
                  fontSize: 16,
                  color: _redBorder,
                  fontWeight: FontWeight.w500,
                ),
              ),
              FilledButton(
                onPressed: () => _markDisposed(item.id),
                style: FilledButton.styleFrom(
                  backgroundColor: _redBorder,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 22,
                    vertical: 14,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                ),
                child: const Text(
                  'Mark Disposed',
                  style: TextStyle(fontSize: 15.5, fontWeight: FontWeight.w700),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildStatusCard(ExpiryMedicineItem item) {
    final bool isSoon = item.category == ExpiryCategory.expiringSoon;
    final Color borderColor = isSoon ? _amberBorder : _cardBorder;
    final Color subtitleColor = isSoon ? _amberText : _textSecondary;
    final Color badgeBg = isSoon ? _amberBg : _greenBg;
    final Color badgeFg = isSoon ? _amberText : _greenText;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(26),
        border: Border.all(color: borderColor, width: isSoon ? 1.4 : 1.1),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item.name,
                  style: const TextStyle(
                    fontSize: 19.5,
                    fontWeight: FontWeight.w700,
                    color: _textPrimary,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  item.dateSubtitle,
                  style: TextStyle(
                    fontFamily: 'monospace',
                    fontSize: 15,
                    color: subtitleColor,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 12),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            decoration: BoxDecoration(
              color: badgeBg,
              borderRadius: BorderRadius.circular(999),
            ),
            child: Text(
              item.badgeText,
              style: TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w700,
                color: badgeFg,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _SectionHeader extends StatelessWidget {
  final IconData icon;
  final Color iconColor;
  final String title;
  final Color titleColor;

  const _SectionHeader({
    required this.icon,
    required this.iconColor,
    required this.title,
    required this.titleColor,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, color: iconColor, size: 22),
        const SizedBox(width: 8),
        Text(
          title,
          style: TextStyle(
            fontSize: 18.5,
            fontWeight: FontWeight.w700,
            color: titleColor,
          ),
        ),
      ],
    );
  }
}
