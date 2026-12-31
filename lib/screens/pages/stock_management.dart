import 'package:flutter/material.dart';

void main() {
  runApp(const PillTrackStockApp());
}

class PillTrackStockApp extends StatelessWidget {
  const PillTrackStockApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Pill Track - Stock Management',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: const Color(0xFFF6F9F8),
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF066B5B),
          primary: const Color(0xFF066B5B),
        ),
      ),
      home: const StockManagementScreen(),
    );
  }
}

class StockMedicine {
  final String id;
  final String name;
  final String subtitle;
  final String unitLabel;
  final int quantity;
  final int capacity;
  final int lowThreshold;
  final bool showRefillButton;
  final bool showRefillIcon;
  final String? supplyNote;

  const StockMedicine({
    required this.id,
    required this.name,
    required this.subtitle,
    required this.unitLabel,
    required this.quantity,
    required this.capacity,
    required this.lowThreshold,
    this.showRefillButton = true,
    this.showRefillIcon = true,
    this.supplyNote,
  });

  bool get isLow => quantity <= lowThreshold;

  StockMedicine copyWith({int? quantity}) {
    return StockMedicine(
      id: id,
      name: name,
      subtitle: subtitle,
      unitLabel: unitLabel,
      quantity: quantity ?? this.quantity,
      capacity: capacity,
      lowThreshold: lowThreshold,
      showRefillButton: showRefillButton,
      showRefillIcon: showRefillIcon,
      supplyNote: supplyNote,
    );
  }
}

class StockManagementScreen extends StatefulWidget {
  const StockManagementScreen({super.key});

  @override
  State<StockManagementScreen> createState() => _StockManagementScreenState();
}

class _StockManagementScreenState extends State<StockManagementScreen> {
  static const Color _tealDark = Color(0xFF066B5B);
  static const Color _tealSoft = Color(0xFFCDEEE4);
  static const Color _greenBg = Color(0xFFDCF5E7);
  static const Color _greenText = Color(0xFF0E7A48);
  static const Color _amberBg = Color(0xFFFAF1DA);
  static const Color _amberBorder = Color(0xFFE2C388);
  static const Color _amberText = Color(0xFF9C4B09);
  static const Color _cardBorder = Color(0xFFE3EAE6);
  static const Color _stepperBg = Color(0xFFF0F3F1);
  static const Color _textPrimary = Color(0xFF151C1A);
  static const Color _textSecondary = Color(0xFF5A6561);

  List<StockMedicine> _items = [
    const StockMedicine(
      id: 'lisinopril',
      name: 'Lisinopril 10mg',
      subtitle: 'Refill reminder active',
      unitLabel: 'left',
      quantity: 4,
      capacity: 30,
      lowThreshold: 5,
      showRefillButton: true,
      showRefillIcon: true,
    ),
    const StockMedicine(
      id: 'vitd',
      name: 'Vitamin D3 2000 IU',
      subtitle: 'Refill threshold: 7 softgels',
      unitLabel: 'left',
      quantity: 5,
      capacity: 30,
      lowThreshold: 5,
      showRefillButton: true,
      showRefillIcon: false,
    ),
    const StockMedicine(
      id: 'metformin',
      name: 'Metformin 500mg',
      subtitle: '12 days supply remaining',
      unitLabel: 'left',
      quantity: 24,
      capacity: 30,
      lowThreshold: 5,
      showRefillButton: false,
      supplyNote: '12 days supply remaining',
    ),
  ];

  int get _lowStockCount => _items.where((m) => m.isLow).length;
  int get _wellStockedCount => 4;

  void _stepQuantity(String id, int delta) {
    setState(() {
      _items = _items.map((item) {
        if (item.id != id) return item;
        final next = (item.quantity + delta).clamp(0, 999);
        return item.copyWith(quantity: next);
      }).toList();
    });
  }

  void _logRefill(String id) {
    setState(() {
      _items = _items.map((item) {
        if (item.id != id) return item;
        return item.copyWith(quantity: item.capacity);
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
            const SizedBox(height: 20),
            _buildSummaryRow(),
            const SizedBox(height: 20),
            ..._items.map(
              (item) => Padding(
                padding: const EdgeInsets.only(bottom: 16),
                child: _buildStockCard(item),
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
              'Stock Management',
              style: TextStyle(
                fontSize: 25,
                fontWeight: FontWeight.w700,
                color: _textPrimary,
                letterSpacing: -0.3,
              ),
            ),
            SizedBox(height: 2),
            Text(
              'Track quantities & refill reminders',
              style: TextStyle(fontSize: 15.5, color: _textSecondary),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildSummaryRow() {
    return Row(
      children: [
        Expanded(
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
            decoration: BoxDecoration(
              color: _amberBg,
              borderRadius: BorderRadius.circular(22),
              border: Border.all(color: _amberBorder, width: 1.4),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '$_lowStockCount',
                  style: const TextStyle(
                    fontSize: 30,
                    fontWeight: FontWeight.w700,
                    color: _amberText,
                    height: 1.05,
                  ),
                ),
                const SizedBox(height: 6),
                const Text(
                  'Low Stock (≤5 left)',
                  style: TextStyle(fontSize: 15.5, color: _amberText),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(width: 14),
        Expanded(
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(22),
              border: Border.all(color: _cardBorder, width: 1.2),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '$_wellStockedCount',
                  style: const TextStyle(
                    fontSize: 30,
                    fontWeight: FontWeight.w700,
                    color: _tealDark,
                    height: 1.05,
                  ),
                ),
                const SizedBox(height: 6),
                const Text(
                  'Well Stocked',
                  style: TextStyle(fontSize: 15.5, color: _textSecondary),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildStockCard(StockMedicine item) {
    final bool isLow = item.isLow;
    final Color borderColor = isLow ? _amberBorder : _cardBorder;
    final Color barColor = isLow ? _amberText : _tealDark;
    final double ratio = (item.quantity / item.capacity).clamp(0.05, 1.0);

    return Container(
      padding: const EdgeInsets.fromLTRB(20, 20, 20, 20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(28),
        border: Border.all(color: borderColor, width: isLow ? 1.4 : 1.1),
      ),
      child: Column(
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Reserved slot for optional medicine thumbnail
              const SizedBox(width: 72, height: 48),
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
                    const SizedBox(height: 3),
                    Text(
                      item.subtitle,
                      style: TextStyle(
                        fontSize: 15.5,
                        color: isLow ? _amberText : _textSecondary,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 10),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 7,
                ),
                decoration: BoxDecoration(
                  color: isLow ? _amberBg : _greenBg,
                  borderRadius: BorderRadius.circular(999),
                ),
                child: Text(
                  isLow ? 'Low Stock' : '${item.quantity} ${item.unitLabel}',
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                    color: isLow ? _amberText : _greenText,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 18),
          ClipRRect(
            borderRadius: BorderRadius.circular(999),
            child: LinearProgressIndicator(
              value: ratio,
              minHeight: 9,
              backgroundColor: _stepperBg,
              valueColor: AlwaysStoppedAnimation<Color>(barColor),
            ),
          ),
          if (item.showRefillButton) ...[
            const SizedBox(height: 18),
            Row(
              children: [
                _StepperButton(
                  icon: Icons.remove,
                  onTap: () => _stepQuantity(item.id, -1),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 14),
                  child: Text(
                    '${item.quantity} ${item.unitLabel}',
                    style: const TextStyle(
                      fontFamily: 'monospace',
                      fontSize: 18,
                      fontWeight: FontWeight.w700,
                      color: _textPrimary,
                    ),
                  ),
                ),
                _StepperButton(
                  icon: Icons.add,
                  onTap: () => _stepQuantity(item.id, 1),
                ),
                const Spacer(),
                SizedBox(
                  height: 52,
                  child: item.showRefillIcon
                      ? FilledButton.icon(
                          onPressed: () => _logRefill(item.id),
                          style: FilledButton.styleFrom(
                            backgroundColor: _tealDark,
                            foregroundColor: Colors.white,
                            padding: const EdgeInsets.symmetric(horizontal: 20),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(16),
                            ),
                          ),
                          icon: const Icon(
                            Icons.shopping_bag_outlined,
                            size: 20,
                          ),
                          label: const Text(
                            'Log Refill',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        )
                      : FilledButton(
                          onPressed: () => _logRefill(item.id),
                          style: FilledButton.styleFrom(
                            backgroundColor: _tealSoft,
                            foregroundColor: _textPrimary,
                            padding: const EdgeInsets.symmetric(horizontal: 24),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(16),
                            ),
                          ),
                          child: const Text(
                            'Log Refill',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w700,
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

class _StepperButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;

  const _StepperButton({required this.icon, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Material(
      color: const Color(0xFFF0F3F1),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(14),
        side: const BorderSide(color: Color(0xFFDCE2DF)),
      ),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(14),
        child: SizedBox(
          width: 48,
          height: 48,
          child: Icon(icon, color: const Color(0xFF151C1A), size: 20),
        ),
      ),
    );
  }
}
