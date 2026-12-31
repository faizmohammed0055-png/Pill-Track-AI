import 'package:flutter/material.dart';
import 'package:pill_track/navigation/app_routes.dart';

void main() {
  runApp(const PillTrackDetailsApp());
}

class PillTrackDetailsApp extends StatelessWidget {
  const PillTrackDetailsApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Pill Track - Medicine Details',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: const Color(0xFFF6F9F8),
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF066B5B),
          primary: const Color(0xFF066B5B),
        ),
      ),
      home: MedicineDetailsScreen(medicine: MedicineDetailsData.samples.first),
    );
  }
}

enum MedicineStateKind { active, lowStock, inStock, expiringSoon, expired }

class MedicineDetailsData {
  final String id;
  final String name;
  final String formAndManufacturer;
  final String badgeText;
  final MedicineStateKind state;
  final String dosage;
  final String foodRule;
  final List<String> reminderTimes;
  final String? prnNote;
  final String remainingText;
  final String purchasedText;
  final String expiryLabel;
  final String expiryDateText;
  final List<String> precautions;
  final String? expiredBannerTitle;
  final String? expiredBannerBody;
  final String? disposalGuidance;

  const MedicineDetailsData({
    required this.id,
    required this.name,
    required this.formAndManufacturer,
    required this.badgeText,
    required this.state,
    required this.dosage,
    required this.foodRule,
    this.reminderTimes = const [],
    this.prnNote,
    required this.remainingText,
    required this.purchasedText,
    this.expiryLabel = 'Expires',
    required this.expiryDateText,
    this.precautions = const [],
    this.expiredBannerTitle,
    this.expiredBannerBody,
    this.disposalGuidance,
  });

  static const List<MedicineDetailsData> samples = [
    MedicineDetailsData(
      id: 'metformin',
      name: 'Metformin 500mg',
      formAndManufacturer: 'Oral Tablet • Sun Pharma',
      badgeText: 'Active',
      state: MedicineStateKind.active,
      dosage: '1 Tablet (500mg)',
      foodRule: 'With Food',
      reminderTimes: ['07:30 AM', '07:30 PM'],
      remainingText: '24 tabs',
      purchasedText: 'Nov  02',
      expiryDateText: 'Dec  18',
      precautions: [
        'Store at room temperature below 25°C away from moisture and direct sunlight.',
        'Take with or immediately after meals to reduce stomach upset.',
      ],
    ),
    MedicineDetailsData(
      id: 'lisinopril',
      name: 'Lisinopril 10mg',
      formAndManufacturer: 'Oral Tablet • Lupin Pharma',
      badgeText: 'Low Stock: 4 left',
      state: MedicineStateKind.lowStock,
      dosage: '1 Tablet (10mg)',
      foodRule: 'Before Food',
      reminderTimes: ['08:00 AM'],
      remainingText: '4 tabs',
      purchasedText: 'Nov  02',
      expiryDateText: 'Mar  12',
      precautions: [
        'Keep tightly closed at 20°C–25°C away from heat and humidity.',
        'Rise slowly from sitting or lying positions to avoid dizziness.',
      ],
    ),
    MedicineDetailsData(
      id: 'atorvastatin',
      name: 'Atorvastatin 20mg',
      formAndManufacturer: 'Film-Coated Tablet • Pfizer',
      badgeText: 'In Stock',
      state: MedicineStateKind.inStock,
      dosage: '1 Tablet (20mg)',
      foodRule: 'After Dinner',
      reminderTimes: ['09:00 PM'],
      remainingText: '18 tabs',
      purchasedText: 'Nov  14',
      expiryDateText: 'May  04',
      precautions: [
        'Store at room temperature below 25°C in original blister pack.',
        'Avoid large amounts of grapefruit juice while taking this medicine.',
      ],
    ),
    MedicineDetailsData(
      id: 'vitd',
      name: 'Vitamin D3 2000 IU',
      formAndManufacturer: 'Softgel Capsule • Nature Made',
      badgeText: 'Low Stock: 5 left',
      state: MedicineStateKind.lowStock,
      dosage: '1 Softgel',
      foodRule: 'With Meal',
      reminderTimes: ['08:30 AM'],
      remainingText: '5 caps',
      purchasedText: 'Oct  20',
      expiryDateText: 'Aug  22',
      precautions: [
        'Keep amber bottle tightly sealed in a cool, dry cabinet.',
        'Best absorbed when taken alongside a meal containing healthy fats.',
      ],
    ),
    MedicineDetailsData(
      id: 'ibuprofen',
      name: 'Ibuprofen 400mg',
      formAndManufacturer: 'Coated Tablet • Advil / Haleon',
      badgeText: 'Expiring in 3d',
      state: MedicineStateKind.expiringSoon,
      dosage: '1 Tablet (400mg)',
      foodRule: 'After Food',
      prnNote:
          'Take as needed for pain or fever. Do not exceed 3 tablets in 24 hours.',
      remainingText: '8 tabs',
      purchasedText: 'Jun  10',
      expiryDateText: 'Dec  04',
      precautions: [
        'Store at 20°C–25°C. Replace pack before Dec 04 expiry.',
        'Always take with food or milk to protect the stomach lining.',
      ],
    ),
    MedicineDetailsData(
      id: 'amoxicillin',
      name: 'Amoxicillin 500mg',
      formAndManufacturer: 'Oral Capsule • Sandoz',
      badgeText: 'Expired',
      state: MedicineStateKind.expired,
      dosage: '1 Capsule (500mg)',
      foodRule: 'With Food',
      remainingText: '2 caps',
      purchasedText: 'Oct  12',
      expiryLabel: 'Expired',
      expiryDateText: 'Nov  28',
      expiredBannerTitle: 'Expired Medicine — Do Not Take',
      expiredBannerBody:
          'This antibiotic expired on Nov 28, 2026. Return unused capsules to a pharmacy take-back bin.',
      disposalGuidance:
          'Do not flush antibiotics down the sink. Drop off leftover capsules at your local pharmacy or municipal disposal kiosk.',
    ),
  ];
}

class MedicineDetailsScreen extends StatelessWidget {
  final MedicineDetailsData medicine;

  const MedicineDetailsScreen({super.key, required this.medicine});

  static const Color _tealDark = Color(0xFF066B5B);
  static const Color _tealSoft = Color(0xFFD2EFE6);
  static const Color _tileGray = Color(0xFFF1F4F2);
  static const Color _cardBorder = Color(0xFFE3EAE6);
  static const Color _textPrimary = Color(0xFF151C1A);
  static const Color _textSecondary = Color(0xFF5A6561);
  static const Color _amberBg = Color(0xFFFAF1DA);
  static const Color _amberBorder = Color(0xFFE2C388);
  static const Color _amberText = Color(0xFF8F4707);
  static const Color _redBg = Color(0xFFFDE5E3);
  static const Color _redBorder = Color(0xFFC92A2A);

  bool get _isExpired => medicine.state == MedicineStateKind.expired;
  bool get _isLowStock => medicine.state == MedicineStateKind.lowStock;
  bool get _isExpiringSoon => medicine.state == MedicineStateKind.expiringSoon;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: ListView(
                padding: const EdgeInsets.fromLTRB(18, 12, 18, 16),
                children: [
                  _buildAppBar(context),
                  const SizedBox(height: 18),
                  if (_isExpired && medicine.expiredBannerTitle != null) ...[
                    _buildExpiredAlertBanner(),
                    const SizedBox(height: 16),
                  ],
                  _buildIdentityCard(),
                  const SizedBox(height: 16),
                  if (!_isExpired) ...[
                    _buildScheduleCard(context),
                    const SizedBox(height: 16),
                  ],
                  _buildStockAndExpiryCard(context),
                  const SizedBox(height: 16),
                  _isExpired ? _buildDisposalCard() : _buildPrecautionsCard(),
                ],
              ),
            ),
            _buildBottomBar(context),
          ],
        ),
      ),
    );
  }

  Widget _buildAppBar(BuildContext context) {
    return Row(
      children: [
        _CircleIconButton(
          icon: Icons.arrow_back,
          onTap: () => Navigator.maybePop(context),
        ),
        const SizedBox(width: 14),
        const Expanded(
          child: Text(
            'Medicine Details',
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.w700,
              color: _textPrimary,
            ),
          ),
        ),
        if (!_isExpired)
          _CircleIconButton(
            icon: Icons.edit_outlined,
            iconColor: _tealDark,
            onTap: () => Navigator.pushNamed(context, AppRoutes.addMedicine),
          ),
      ],
    );
  }

  Widget _buildExpiredAlertBanner() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: _redBg,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: const Color(0xFFF3B5B0), width: 1.2),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Padding(
            padding: EdgeInsets.only(top: 2),
            child: Icon(Icons.error_outline, color: _redBorder, size: 22),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  medicine.expiredBannerTitle!,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                    color: Color(0xFF9F1D14),
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  medicine.expiredBannerBody ?? '',
                  style: const TextStyle(
                    fontSize: 14.5,
                    color: Color(0xFFA6281E),
                    height: 1.38,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildIdentityCard() {
    Color borderColor = _cardBorder;
    double borderWidth = 1.1;
    Color badgeBg = _tealSoft;
    Color badgeFg = _tealDark;

    if (_isExpired) {
      borderColor = const Color(0xFFE59D97);
      borderWidth = 1.4;
      badgeBg = _redBorder;
      badgeFg = Colors.white;
    } else if (_isLowStock || _isExpiringSoon) {
      borderColor = _amberBorder;
      borderWidth = 1.3;
      badgeBg = _amberBg;
      badgeFg = _amberText;
    }

    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(26),
        border: Border.all(color: borderColor, width: borderWidth),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          _buildMedicineThumb(),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 11,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: badgeBg,
                    borderRadius: BorderRadius.circular(999),
                  ),
                  child: Text(
                    medicine.badgeText,
                    style: TextStyle(
                      fontSize: 12.5,
                      fontWeight: FontWeight.w700,
                      color: badgeFg,
                    ),
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  medicine.name,
                  style: const TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.w700,
                    color: _textPrimary,
                    height: 1.15,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  medicine.formAndManufacturer,
                  style: const TextStyle(fontSize: 14.5, color: _textSecondary),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMedicineThumb() {
    if (_isExpired) {
      return Container(
        width: 96,
        height: 96,
        decoration: BoxDecoration(
          color: _redBg,
          borderRadius: BorderRadius.circular(22),
        ),
        child: const Icon(
          Icons.report_gmailerrorred_rounded,
          color: _redBorder,
          size: 42,
        ),
      );
    }

    return Container(
      width: 96,
      height: 96,
      decoration: BoxDecoration(
        color: _isExpiringSoon ? _amberBg : _tileGray,
        borderRadius: BorderRadius.circular(22),
      ),
      child: Icon(
        _isExpiringSoon ? Icons.event_busy_outlined : Icons.medication_outlined,
        color: _isExpiringSoon ? _amberText : _tealDark,
        size: 42,
      ),
    );
  }

  Widget _buildScheduleCard(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(26),
        border: Border.all(color: _cardBorder, width: 1.1),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Schedule & Dosage',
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
                  'Reminders',
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                    color: _tealDark,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          Row(
            children: [
              Expanded(
                child: _InfoTile(
                  label: 'Dosage',
                  value: medicine.dosage,
                  valueColor: _textPrimary,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _InfoTile(
                  label: 'Food Rule',
                  value: medicine.foodRule,
                  valueColor: _tealDark,
                ),
              ),
            ],
          ),
          if (medicine.reminderTimes.isNotEmpty) ...[
            const SizedBox(height: 14),
            Wrap(
              spacing: 10,
              runSpacing: 8,
              children: medicine.reminderTimes.map((time) {
                return Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 14,
                    vertical: 9,
                  ),
                  decoration: BoxDecoration(
                    color: _tealSoft,
                    borderRadius: BorderRadius.circular(999),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(Icons.alarm, size: 16, color: _tealDark),
                      const SizedBox(width: 6),
                      Text(
                        time,
                        style: const TextStyle(
                          fontFamily: 'monospace',
                          fontSize: 14,
                          fontWeight: FontWeight.w700,
                          color: _tealDark,
                        ),
                      ),
                    ],
                  ),
                );
              }).toList(),
            ),
          ],
          if (medicine.prnNote != null) ...[
            const SizedBox(height: 12),
            Text(
              medicine.prnNote!,
              style: const TextStyle(
                fontSize: 14.5,
                color: _textSecondary,
                height: 1.38,
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildStockAndExpiryCard(BuildContext context) {
    Color remainingBg = _tileGray;
    Color remainingFg = _textPrimary;
    if (_isLowStock) {
      remainingBg = _amberBg;
      remainingFg = _amberText;
    }

    Color expiryBg = _tileGray;
    Color expiryFg = _tealDark;
    if (_isExpired) {
      expiryBg = _redBg;
      expiryFg = _redBorder;
    } else if (_isExpiringSoon) {
      expiryBg = _amberBg;
      expiryFg = _amberText;
    }

    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(26),
        border: Border.all(color: _cardBorder, width: 1.1),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Stock & Expiry',
                style: TextStyle(
                  fontSize: 19,
                  fontWeight: FontWeight.w700,
                  color: _textPrimary,
                ),
              ),
              if (!_isExpired)
                TextButton(
                  onPressed: () =>
                      Navigator.pushNamed(context, AppRoutes.expiryTracking),
                  style: TextButton.styleFrom(
                    padding: EdgeInsets.zero,
                    minimumSize: Size.zero,
                    tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                  ),
                  child: Text(
                    _isExpiringSoon ? 'Expiry View' : 'Manage',
                    style: const TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w700,
                      color: _tealDark,
                    ),
                  ),
                ),
            ],
          ),
          const SizedBox(height: 14),
          Row(
            children: [
              Expanded(
                child: _InfoTile(
                  label: 'Remaining',
                  value: medicine.remainingText,
                  bgColor: remainingBg,
                  labelColor: _isLowStock ? _amberText : _textSecondary,
                  valueColor: remainingFg,
                  monospaceValue: false,
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: _InfoTile(
                  label: 'Purchased',
                  value: medicine.purchasedText,
                  valueColor: _textPrimary,
                  monospaceValue: true,
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: _InfoTile(
                  label: medicine.expiryLabel,
                  value: medicine.expiryDateText,
                  bgColor: expiryBg,
                  labelColor: _isExpired ? _redBorder : _textSecondary,
                  valueColor: expiryFg,
                  monospaceValue: true,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildPrecautionsCard() {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(26),
        border: Border.all(color: _cardBorder, width: 1.1),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Storage & Precautions',
            style: TextStyle(
              fontSize: 19,
              fontWeight: FontWeight.w700,
              color: _textPrimary,
            ),
          ),
          const SizedBox(height: 14),
          for (int i = 0; i < medicine.precautions.length; i++) ...[
            if (i > 0) const SizedBox(height: 14),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(
                  i == 0 ? Icons.thermostat_outlined : Icons.info_outline,
                  color: i == 0 ? _tealDark : _amberText,
                  size: 20,
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    medicine.precautions[i],
                    style: const TextStyle(
                      fontSize: 15,
                      color: _textSecondary,
                      height: 1.4,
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

  Widget _buildDisposalCard() {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(26),
        border: Border.all(color: _cardBorder, width: 1.1),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Safe Disposal',
            style: TextStyle(
              fontSize: 19,
              fontWeight: FontWeight.w700,
              color: _textPrimary,
            ),
          ),
          const SizedBox(height: 10),
          Text(
            medicine.disposalGuidance ?? '',
            style: const TextStyle(
              fontSize: 15.5,
              color: _textSecondary,
              height: 1.45,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBottomBar(BuildContext context) {
    if (_isExpired) {
      return Padding(
        padding: const EdgeInsets.fromLTRB(18, 6, 18, 16),
        child: SizedBox(
          height: 54,
          child: FilledButton.icon(
            onPressed: () => ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Medicine marked as disposed.')),
            ),
            style: FilledButton.styleFrom(
              backgroundColor: _redBorder,
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(18),
              ),
            ),
            icon: const Icon(Icons.delete_outline_rounded),
            label: const Text(
              'Mark Disposed Safely',
              style: TextStyle(fontSize: 16.5, fontWeight: FontWeight.w700),
            ),
          ),
        ),
      );
    }

    return Padding(
      padding: const EdgeInsets.fromLTRB(18, 6, 18, 16),
      child: Row(
        children: [
          Expanded(
            child: SizedBox(
              height: 54,
              child: FilledButton.icon(
                onPressed: () =>
                    Navigator.pushNamed(context, AppRoutes.purchaseHistory),
                style: FilledButton.styleFrom(
                  backgroundColor: _tealSoft,
                  foregroundColor: _textPrimary,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(18),
                  ),
                ),
                icon: const Icon(Icons.receipt_long_outlined, size: 20),
                label: const Text(
                  'Refill Log',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
                ),
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: SizedBox(
              height: 54,
              child: FilledButton.icon(
                onPressed: () => ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('Dose logged for ${medicine.name}.')),
                ),
                style: FilledButton.styleFrom(
                  backgroundColor: _tealDark,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(18),
                  ),
                ),
                icon: Icon(
                  _isExpiringSoon
                      ? Icons.event_busy_outlined
                      : Icons.check_circle_outline,
                  size: 20,
                ),
                label: Text(
                  _isExpiringSoon ? 'Expiry Alert' : 'Log Dose',
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _CircleIconButton extends StatelessWidget {
  final IconData icon;
  final Color iconColor;
  final VoidCallback onTap;

  const _CircleIconButton({
    required this.icon,
    this.iconColor = const Color(0xFF151C1A),
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 48,
      height: 48,
      decoration: BoxDecoration(
        color: Colors.white,
        shape: BoxShape.circle,
        border: Border.all(color: const Color(0xFFE3EAE6)),
      ),
      child: IconButton(
        onPressed: onTap,
        icon: Icon(icon, color: iconColor, size: 22),
      ),
    );
  }
}

class _InfoTile extends StatelessWidget {
  final String label;
  final String value;
  final Color bgColor;
  final Color labelColor;
  final Color valueColor;
  final bool monospaceValue;

  const _InfoTile({
    required this.label,
    required this.value,
    this.bgColor = const Color(0xFFF1F4F2),
    this.labelColor = const Color(0xFF5A6561),
    required this.valueColor,
    this.monospaceValue = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: TextStyle(fontSize: 13, color: labelColor)),
          const SizedBox(height: 4),
          Text(
            value,
            style: TextStyle(
              fontFamily: monospaceValue ? 'monospace' : null,
              fontSize: monospaceValue ? 15 : 16.5,
              fontWeight: FontWeight.w700,
              color: valueColor,
            ),
          ),
        ],
      ),
    );
  }
}
