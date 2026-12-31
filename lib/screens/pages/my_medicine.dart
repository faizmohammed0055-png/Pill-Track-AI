import 'package:flutter/material.dart';
import 'package:pill_track/navigation/app_routes.dart';
import 'package:pill_track/screens/pages/medicine_details.dart';

void main() {
  runApp(const PillTrackMedicinesApp());
}

class PillTrackMedicinesApp extends StatelessWidget {
  const PillTrackMedicinesApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Pill Track - My Medicines',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: const Color(0xFFF6F9F8),
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF066B5B),
          primary: const Color(0xFF066B5B),
        ),
      ),
      home: const MyMedicinesScreen(),
    );
  }
}

enum MedicineFilter { all, lowStock, expiring }

enum MedicineVisualKind {
  bottlePhoto,
  vitaminPhoto,
  amberBottleIcon,
  dropIcon,
  expiredOctagon,
  plain,
}

class MedicineItem {
  final String id;
  final String name;
  final String scheduleText;
  final String stockLine;
  final int unitsLeft;
  final int maxUnits;
  final int? daysSupplyRemaining;
  final String statusBadge;
  final bool isLowStock;
  final bool isExpiringSoon;
  final bool isExpired;
  final bool isDisposed;
  final MedicineVisualKind visualKind;

  const MedicineItem({
    required this.id,
    required this.name,
    required this.scheduleText,
    required this.stockLine,
    required this.unitsLeft,
    required this.maxUnits,
    required this.statusBadge,
    required this.visualKind,
    this.daysSupplyRemaining,
    this.isLowStock = false,
    this.isExpiringSoon = false,
    this.isExpired = false,
    this.isDisposed = false,
  });

  MedicineItem copyWith({
    int? unitsLeft,
    String? stockLine,
    String? statusBadge,
    bool? isLowStock,
    bool? isDisposed,
  }) {
    return MedicineItem(
      id: id,
      name: name,
      scheduleText: scheduleText,
      stockLine: stockLine ?? this.stockLine,
      unitsLeft: unitsLeft ?? this.unitsLeft,
      maxUnits: maxUnits,
      daysSupplyRemaining: daysSupplyRemaining,
      statusBadge: statusBadge ?? this.statusBadge,
      isLowStock: isLowStock ?? this.isLowStock,
      isExpiringSoon: isExpiringSoon,
      isExpired: isExpired,
      isDisposed: isDisposed ?? this.isDisposed,
      visualKind: visualKind,
    );
  }
}

class MyMedicinesScreen extends StatefulWidget {
  const MyMedicinesScreen({super.key});

  @override
  State<MyMedicinesScreen> createState() => _MyMedicinesScreenState();
}

class _MyMedicinesScreenState extends State<MyMedicinesScreen> {
  static const Color _tealDark = Color(0xFF066B5B);
  static const Color _tealAccent = Color(0xFF0D7A68);
  static const Color _tealSoft = Color(0xFFD9EFE9);
  static const Color _surfaceGray = Color(0xFFECEFED);
  static const Color _borderGray = Color(0xFFE1E8E4);
  static const Color _textPrimary = Color(0xFF151C1A);
  static const Color _textSecondary = Color(0xFF5A6561);
  static const Color _amberBg = Color(0xFFFAF1DA);
  static const Color _amberBorder = Color(0xFFE5C98E);
  static const Color _amberText = Color(0xFF9C4B09);
  static const Color _redBg = Color(0xFFFDE8E6);
  static const Color _redBorder = Color(0xFFC92A2A);
  static const Color _redText = Color(0xFFB42318);

  final TextEditingController _searchController = TextEditingController();
  MedicineFilter _selectedFilter = MedicineFilter.all;
  static const int _navIndex = 1;

  List<MedicineItem> _medicines = [
    const MedicineItem(
      id: 'lisinopril',
      name: 'Lisinopril 10mg',
      scheduleText: '1 tablet • 08:00 AM before food',
      stockLine: '4 left  •  Exp Mar 12, 2027',
      unitsLeft: 4,
      maxUnits: 30,
      daysSupplyRemaining: 4,
      statusBadge: 'Low: 4 left',
      isLowStock: true,
      visualKind: MedicineVisualKind.bottlePhoto,
    ),
    const MedicineItem(
      id: 'atorvastatin',
      name: 'Atorvastatin 20mg',
      scheduleText: '1 tablet • 09:00 PM after dinner',
      stockLine: '18 left  •  Exp May 04, 2027',
      unitsLeft: 18,
      maxUnits: 30,
      statusBadge: 'In Stock',
      visualKind: MedicineVisualKind.plain,
    ),
    const MedicineItem(
      id: 'vitd',
      name: 'Vitamin D3 2000 IU',
      scheduleText: '1 softgel • 08:30 AM with meal',
      stockLine: '5 left  •  Exp Aug 22, 2027',
      unitsLeft: 5,
      maxUnits: 30,
      daysSupplyRemaining: 5,
      statusBadge: 'Low: 5 left',
      isLowStock: true,
      visualKind: MedicineVisualKind.vitaminPhoto,
    ),
    const MedicineItem(
      id: 'ibuprofen',
      name: 'Ibuprofen 400mg',
      scheduleText: 'As needed • After food',
      stockLine: '8 left  •  Exp Dec 04, 2026',
      unitsLeft: 8,
      maxUnits: 20,
      statusBadge: 'Exp in 3d',
      isExpiringSoon: true,
      visualKind: MedicineVisualKind.amberBottleIcon,
    ),
    const MedicineItem(
      id: 'amoxicillin',
      name: 'Amoxicillin 500mg',
      scheduleText: 'Course completed • Dispose safely',
      stockLine: '2 left  •  Exp Nov 28, 2026',
      unitsLeft: 2,
      maxUnits: 15,
      statusBadge: 'Expired',
      isExpired: true,
      visualKind: MedicineVisualKind.expiredOctagon,
    ),
    const MedicineItem(
      id: 'eyedrops',
      name: 'Eye Drops 0.5%',
      scheduleText: '1 drop • Twice daily',
      stockLine: '1 btl  •  Exp Dec 05, 2026',
      unitsLeft: 1,
      maxUnits: 1,
      statusBadge: 'Exp in 4d',
      isExpiringSoon: true,
      visualKind: MedicineVisualKind.dropIcon,
    ),
  ];

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  List<MedicineItem> get _filteredMedicines {
    final query = _searchController.text.trim().toLowerCase();
    return _medicines.where((item) {
      if (item.isDisposed && _selectedFilter != MedicineFilter.all) {
        return false;
      }
      final matchesTab = switch (_selectedFilter) {
        MedicineFilter.all => true,
        MedicineFilter.lowStock => item.isLowStock,
        MedicineFilter.expiring => item.isExpired || item.isExpiringSoon,
      };
      if (!matchesTab) return false;
      if (query.isEmpty) return true;
      return item.name.toLowerCase().contains(query) ||
          item.scheduleText.toLowerCase().contains(query);
    }).toList();
  }

  String get _subtitleText {
    final lowCount = _medicines
        .where((m) => m.isLowStock && !m.isDisposed)
        .length;
    final expCount = _medicines
        .where((m) => m.isExpired && !m.isDisposed)
        .length;
    final soonCount = _medicines
        .where((m) => m.isExpiringSoon && !m.isDisposed)
        .length;

    return switch (_selectedFilter) {
      MedicineFilter.all =>
        '${_medicines.length} active prescriptions & supplements',
      MedicineFilter.lowStock => '$lowCount medicines running low on stock',
      MedicineFilter.expiring =>
        '$expCount expired • $soonCount expiring within 5 days',
    };
  }

  String get _searchHint {
    return switch (_selectedFilter) {
      MedicineFilter.all => 'Search medicine name...',
      MedicineFilter.lowStock => 'Search low stock medicines...',
      MedicineFilter.expiring => 'Search expiring medicines...',
    };
  }

  void _logRefill(MedicineItem item) {
    setState(() {
      _medicines = _medicines.map((m) {
        if (m.id != item.id) return m;
        final nextUnits = m.maxUnits;
        return m.copyWith(
          unitsLeft: nextUnits,
          stockLine: '$nextUnits left  •  Refilled today',
          statusBadge: 'In Stock',
          isLowStock: false,
        );
      }).toList();
    });
  }

  void _adjustStock(MedicineItem item, int delta) {
    setState(() {
      _medicines = _medicines.map((m) {
        if (m.id != item.id) return m;
        final nextUnits = (m.unitsLeft + delta).clamp(0, 999);
        final stillLow = nextUnits <= 5;
        return m.copyWith(
          unitsLeft: nextUnits,
          stockLine: '$nextUnits left  •  Updated',
          statusBadge: stillLow ? 'Low: $nextUnits left' : 'In Stock',
          isLowStock: stillLow,
        );
      }).toList();
    });
  }

  void _markDisposed(MedicineItem item) {
    setState(() {
      _medicines = _medicines.map((m) {
        if (m.id != item.id) return m;
        return m.copyWith(
          isDisposed: true,
          statusBadge: 'Disposed',
          stockLine: 'Disposed safely',
        );
      }).toList();
    });
  }

  void _openMedicineDetails(MedicineItem item) {
    final details = MedicineDetailsData.samples.firstWhere(
      (medicine) => medicine.id == item.id,
      orElse: () => MedicineDetailsData.samples.first,
    );
    Navigator.pushNamed(context, AppRoutes.medicineDetails, arguments: details);
  }

  @override
  Widget build(BuildContext context) {
    final items = _filteredMedicines;
    final lowStockCount = _medicines
        .where((m) => m.isLowStock && !m.isDisposed)
        .length;

    return Scaffold(
      body: SafeArea(
        bottom: false,
        child: ListView(
          padding: const EdgeInsets.fromLTRB(18, 16, 18, 112),
          children: [
            _buildHeader(),
            const SizedBox(height: 16),
            _buildSearchField(),
            const SizedBox(height: 14),
            _buildSegmentedTabs(),
            const SizedBox(height: 14),
            if (_selectedFilter == MedicineFilter.lowStock) ...[
              _buildInfoBanner(
                bgColor: _amberBg,
                borderColor: _amberBorder,
                icon: Icons.inventory_2_outlined,
                iconColor: _amberText,
                text: RichText(
                  text: TextSpan(
                    style: const TextStyle(
                      fontSize: 14.5,
                      color: _amberText,
                      height: 1.35,
                    ),
                    children: [
                      const TextSpan(
                        text: 'Refill reminders active for items with ',
                      ),
                      const TextSpan(
                        text: '5',
                        style: TextStyle(fontWeight: FontWeight.w700),
                      ),
                      const TextSpan(text: ' or fewer doses left.'),
                    ],
                  ),
                ),
                actionLabel: 'Manage',
                actionColor: _amberText,
                onAction: () =>
                    Navigator.pushNamed(context, AppRoutes.stockManagement),
              ),
              const SizedBox(height: 14),
            ],
            if (_selectedFilter == MedicineFilter.expiring) ...[
              _buildInfoBanner(
                bgColor: _tealSoft,
                borderColor: const Color(0xFFA7D7CA),
                icon: Icons.notifications_none_rounded,
                iconColor: _tealDark,
                text: const Text(
                  'Alerts start 5 days before expiry.',
                  style: TextStyle(
                    fontSize: 14.5,
                    fontWeight: FontWeight.w600,
                    color: _textPrimary,
                  ),
                ),
                actionLabel: 'Full Report',
                actionColor: _tealDark,
                onAction: () =>
                    Navigator.pushNamed(context, AppRoutes.historyReports),
              ),
              const SizedBox(height: 14),
            ],
            ...items.map(
              (item) => Padding(
                padding: const EdgeInsets.only(bottom: 14),
                child: _buildMedicineCard(item, lowStockCount),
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
                'My Medicines',
                style: TextStyle(
                  fontSize: 30,
                  fontWeight: FontWeight.w700,
                  color: _textPrimary,
                  letterSpacing: -0.5,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                _subtitleText,
                style: const TextStyle(fontSize: 15, color: _textSecondary),
              ),
            ],
          ),
        ),
        const SizedBox(width: 12),
        FilledButton.icon(
          onPressed: () => Navigator.pushNamed(context, AppRoutes.addMedicine),
          style: FilledButton.styleFrom(
            backgroundColor: _tealDark,
            foregroundColor: Colors.white,
            padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 13),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
          ),
          icon: const Icon(Icons.add, size: 20),
          label: const Text(
            'Add',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
          ),
        ),
      ],
    );
  }

  Widget _buildSearchField() {
    return TextField(
      controller: _searchController,
      onChanged: (_) => setState(() {}),
      decoration: InputDecoration(
        hintText: _searchHint,
        hintStyle: const TextStyle(color: _textSecondary, fontSize: 16),
        prefixIcon: const Icon(Icons.search, color: _textSecondary),
        filled: true,
        fillColor: Colors.white,
        contentPadding: const EdgeInsets.symmetric(vertical: 15),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(18),
          borderSide: const BorderSide(color: _borderGray, width: 1.2),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(18),
          borderSide: const BorderSide(color: _tealDark, width: 1.5),
        ),
      ),
    );
  }

  Widget _buildSegmentedTabs() {
    final tabs = [
      (MedicineFilter.all, 'All (${_medicines.length})'),
      (MedicineFilter.lowStock, 'Low Stock'),
      (MedicineFilter.expiring, 'Expiring'),
    ];

    return Container(
      padding: const EdgeInsets.all(5),
      decoration: BoxDecoration(
        color: _surfaceGray,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Row(
        children: tabs.map((tab) {
          final (filter, label) = tab;
          final isSelected = _selectedFilter == filter;
          return Expanded(
            child: GestureDetector(
              onTap: () => setState(() => _selectedFilter = filter),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 180),
                padding: const EdgeInsets.symmetric(vertical: 12),
                decoration: BoxDecoration(
                  color: isSelected ? Colors.white : Colors.transparent,
                  borderRadius: BorderRadius.circular(14),
                  boxShadow: isSelected
                      ? [
                          BoxShadow(
                            color: Colors.black.withValues(alpha: 0.05),
                            blurRadius: 6,
                            offset: const Offset(0, 2),
                          ),
                        ]
                      : null,
                ),
                alignment: Alignment.center,
                child: Text(
                  label,
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                    color: isSelected ? _tealDark : _textSecondary,
                  ),
                ),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget _buildInfoBanner({
    required Color bgColor,
    required Color borderColor,
    required IconData icon,
    required Color iconColor,
    required Widget text,
    required String actionLabel,
    required Color actionColor,
    required VoidCallback onAction,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: borderColor),
      ),
      child: Row(
        children: [
          Icon(icon, color: iconColor, size: 22),
          const SizedBox(width: 12),
          Expanded(child: text),
          const SizedBox(width: 8),
          TextButton(
            onPressed: onAction,
            style: TextButton.styleFrom(
              padding: EdgeInsets.zero,
              minimumSize: Size.zero,
              tapTargetSize: MaterialTapTargetSize.shrinkWrap,
            ),
            child: Text(
              actionLabel,
              style: TextStyle(
                color: actionColor,
                fontWeight: FontWeight.w700,
                decoration: TextDecoration.underline,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMedicineCard(MedicineItem item, int lowStockCount) {
    final bool showLowStockActions = _selectedFilter == MedicineFilter.lowStock;
    final bool showDisposeAction =
        _selectedFilter == MedicineFilter.expiring &&
        item.isExpired &&
        !item.isDisposed;

    Color borderColor = _borderGray;
    double borderWidth = 1.1;
    if (item.isExpired && !item.isDisposed) {
      borderColor = showDisposeAction ? _redBorder : const Color(0xFFF3B8B2);
      borderWidth = showDisposeAction ? 1.8 : 1.2;
    } else if (item.isExpiringSoon || showLowStockActions) {
      borderColor = _amberBorder;
      borderWidth = 1.2;
    }

    return GestureDetector(
      onTap: () => _openMedicineDetails(item),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(24),
          border: Border.all(color: borderColor, width: borderWidth),
        ),
        child: Column(
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildLeadingVisual(item),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(
                            child: Text(
                              item.name,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.w700,
                                color: _textPrimary,
                              ),
                            ),
                          ),
                          const SizedBox(width: 8),
                          _buildStatusBadge(item),
                        ],
                      ),
                      const SizedBox(height: 5),
                      Text(
                        item.scheduleText,
                        style: TextStyle(
                          fontSize: 14.5,
                          color: item.isExpired ? _redText : _textSecondary,
                        ),
                      ),
                      const SizedBox(height: 6),
                      if (showLowStockActions &&
                          item.daysSupplyRemaining != null)
                        Text(
                          '${item.daysSupplyRemaining} days supply remaining',
                          style: const TextStyle(
                            fontFamily: 'monospace',
                            fontSize: 14,
                            fontWeight: FontWeight.w700,
                            color: _amberText,
                          ),
                        )
                      else
                        Text(
                          item.stockLine,
                          style: TextStyle(
                            fontFamily: 'monospace',
                            fontSize: 13.5,
                            fontWeight: FontWeight.w600,
                            color: item.isExpired
                                ? _redText
                                : item.isExpiringSoon
                                ? _amberText
                                : _textSecondary,
                          ),
                        ),
                    ],
                  ),
                ),
                if (!showLowStockActions && !showDisposeAction)
                  const Padding(
                    padding: EdgeInsets.only(left: 6, top: 26),
                    child: Icon(Icons.chevron_right, color: _textSecondary),
                  ),
              ],
            ),
            if (showLowStockActions) ...[
              const SizedBox(height: 14),
              ClipRRect(
                borderRadius: BorderRadius.circular(999),
                child: LinearProgressIndicator(
                  value: (item.unitsLeft / item.maxUnits).clamp(0.05, 1.0),
                  minHeight: 7,
                  backgroundColor: _surfaceGray,
                  valueColor: const AlwaysStoppedAnimation<Color>(_amberText),
                ),
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  Expanded(
                    child: SizedBox(
                      height: 48,
                      child: OutlinedButton(
                        onPressed: () => _adjustStock(item, -1),
                        style: OutlinedButton.styleFrom(
                          backgroundColor: _surfaceGray,
                          side: const BorderSide(color: Color(0xFFD5DCD8)),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14),
                          ),
                        ),
                        child: const Text(
                          'Adjust Stock',
                          style: TextStyle(
                            color: _textPrimary,
                            fontWeight: FontWeight.w600,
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
                        onPressed: () => _logRefill(item),
                        style: FilledButton.styleFrom(
                          backgroundColor: lowStockCount > 1
                              ? _tealDark
                              : _tealSoft,
                          foregroundColor: lowStockCount > 1
                              ? Colors.white
                              : _tealDark,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14),
                          ),
                        ),
                        icon: const Icon(Icons.shopping_bag_outlined, size: 19),
                        label: const Text(
                          'Log Refill',
                          style: TextStyle(fontWeight: FontWeight.w700),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ],
            if (showDisposeAction) ...[
              const SizedBox(height: 16),
              SizedBox(
                width: double.infinity,
                height: 50,
                child: FilledButton.icon(
                  onPressed: () => _markDisposed(item),
                  style: FilledButton.styleFrom(
                    backgroundColor: _redBorder,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),
                  icon: const Icon(Icons.delete_outline_rounded, size: 20),
                  label: const Text(
                    'Mark Disposed Safely',
                    style: TextStyle(
                      fontSize: 15.5,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildLeadingVisual(MedicineItem item) {
    switch (item.visualKind) {
      case MedicineVisualKind.plain:
        return const SizedBox(width: 64, height: 64);
      case MedicineVisualKind.amberBottleIcon:
        return Container(
          width: 68,
          height: 68,
          decoration: BoxDecoration(
            color: _amberBg,
            borderRadius: BorderRadius.circular(18),
          ),
          child: const Icon(
            Icons.medication_outlined,
            color: _amberText,
            size: 32,
          ),
        );
      case MedicineVisualKind.dropIcon:
        return Container(
          width: 68,
          height: 68,
          decoration: BoxDecoration(
            color: _amberBg,
            borderRadius: BorderRadius.circular(18),
          ),
          child: const Icon(
            Icons.water_drop_rounded,
            color: _amberText,
            size: 32,
          ),
        );
      case MedicineVisualKind.expiredOctagon:
        return Container(
          width: 68,
          height: 68,
          decoration: BoxDecoration(
            color: _redBg,
            borderRadius: BorderRadius.circular(18),
          ),
          child: const Icon(
            Icons.report_gmailerrorred_rounded,
            color: _redBorder,
            size: 34,
          ),
        );
      case MedicineVisualKind.bottlePhoto:
        return Container(
          width: 68,
          height: 68,
          decoration: BoxDecoration(
            color: _surfaceGray,
            borderRadius: BorderRadius.circular(18),
          ),
          child: const Icon(Icons.medication, color: _tealDark),
        );
      case MedicineVisualKind.vitaminPhoto:
        return Container(
          width: 68,
          height: 68,
          decoration: BoxDecoration(
            color: _tealSoft,
            borderRadius: BorderRadius.circular(18),
          ),
          child: const Icon(Icons.health_and_safety_outlined, color: _tealDark),
        );
    }
  }

  Widget _buildStatusBadge(MedicineItem item) {
    Color bg = _tealSoft;
    Color fg = _tealDark;

    if (item.isExpired && !item.isDisposed) {
      bg = _redBorder;
      fg = Colors.white;
    } else if (item.isExpiringSoon || item.isLowStock) {
      bg = _amberBg;
      fg = _amberText;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 5),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(999),
      ),
      child: Text(
        item.statusBadge,
        style: TextStyle(
          fontSize: 12.5,
          fontWeight: FontWeight.w700,
          color: fg,
        ),
      ),
    );
  }

  Widget _buildBottomBar() {
    return Container(
      decoration: const BoxDecoration(
        color: Colors.white,
        border: Border(top: BorderSide(color: _borderGray)),
      ),
      child: SafeArea(
        top: false,
        child: SizedBox(
          height: 68,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _NavBtn(
                icon: Icons.home_outlined,
                label: 'Home',
                active: _navIndex == 0,
                onTap: () =>
                    Navigator.pushReplacementNamed(context, AppRoutes.home),
              ),
              _NavBtn(
                icon: Icons.medication_rounded,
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
              _NavBtn(
                icon: Icons.notifications_none_rounded,
                label: 'Alerts',
                active: _navIndex == 2,
                onTap: () => Navigator.pushReplacementNamed(
                  context,
                  AppRoutes.notifications,
                ),
              ),
              _NavBtn(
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

class _NavBtn extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool active;
  final VoidCallback onTap;

  const _NavBtn({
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
