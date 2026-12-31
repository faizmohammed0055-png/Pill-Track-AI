import 'package:flutter/material.dart';

void main() {
  runApp(const PillTrackPurchaseHistoryApp());
}

class PillTrackPurchaseHistoryApp extends StatelessWidget {
  const PillTrackPurchaseHistoryApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Pill Track - Purchase History',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: const Color(0xFFF6F9F8),
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF066B5B),
          primary: const Color(0xFF066B5B),
        ),
      ),
      home: const PurchaseHistoryScreen(),
    );
  }
}

class PurchaseRecord {
  final String id;
  final String title;
  final String pharmacy;
  final double amount;
  final String purchasedDate;
  final String statusChip;
  final bool isWarningChip;

  const PurchaseRecord({
    required this.id,
    required this.title,
    required this.pharmacy,
    required this.amount,
    required this.purchasedDate,
    required this.statusChip,
    this.isWarningChip = false,
  });
}

class PurchaseHistoryScreen extends StatefulWidget {
  const PurchaseHistoryScreen({super.key});

  @override
  State<PurchaseHistoryScreen> createState() => _PurchaseHistoryScreenState();
}

class _PurchaseHistoryScreenState extends State<PurchaseHistoryScreen> {
  static const Color _tealDark = Color(0xFF066B5B);
  static const Color _tealGradientEnd = Color(0xFF045D4F);
  static const Color _greenBg = Color(0xFFD9F3E6);
  static const Color _greenText = Color(0xFF0E7A48);
  static const Color _amberBg = Color(0xFFFAF1DA);
  static const Color _amberText = Color(0xFF9C4B09);
  static const Color _cardBorder = Color(0xFFE3EAE6);
  static const Color _dividerColor = Color(0xFFEDF2EF);
  static const Color _textPrimary = Color(0xFF151C1A);
  static const Color _textSecondary = Color(0xFF5A6561);

  final List<PurchaseRecord> _orders = [
    const PurchaseRecord(
      id: '1',
      title: 'Metformin 500mg (30 tabs)',
      pharmacy: 'Walgreens Pharmacy #4012',
      amount: 18.00,
      purchasedDate: 'Purchased Nov  28, 2026',
      statusChip: 'Exp Jun 2027',
    ),
    const PurchaseRecord(
      id: '2',
      title: 'Atorvastatin 20mg (30 tabs)',
      pharmacy: 'CVS Pharmacy',
      amount: 24.50,
      purchasedDate: 'Purchased Nov  14, 2026',
      statusChip: 'Exp May 2027',
    ),
    const PurchaseRecord(
      id: '3',
      title: 'Lisinopril 10mg (30 tabs)',
      pharmacy: 'Walgreens Pharmacy #4012',
      amount: 15.00,
      purchasedDate: 'Purchased Nov  02, 2026',
      statusChip: '4 left',
      isWarningChip: true,
    ),
    const PurchaseRecord(
      id: '4',
      title: 'Vitamin D3 2000 IU (60 softgels)',
      pharmacy: 'Local Health Mart',
      amount: 27.00,
      purchasedDate: 'Purchased Oct  20, 2026',
      statusChip: 'Exp Aug 2027',
    ),
  ];

  double get _totalAmount =>
      _orders.fold(0, (sum, item) => sum + item.amount);

  Future<void> _onAddReceipt() async {
    final nameController = TextEditingController();
    final pharmacyController = TextEditingController();
    final amountController = TextEditingController();

    final created = await showDialog<PurchaseRecord>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Add Purchase Receipt'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: nameController,
              decoration: const InputDecoration(
                labelText: 'Medicine & pack size',
                hintText: 'e.g., Metformin 500mg (30 tabs)',
              ),
            ),
            TextField(
              controller: pharmacyController,
              decoration: const InputDecoration(
                labelText: 'Pharmacy',
                hintText: 'e.g., Apollo Pharmacy',
              ),
            ),
            TextField(
              controller: amountController,
              keyboardType:
                  const TextInputType.numberWithOptions(decimal: true),
              decoration: const InputDecoration(
                labelText: 'Amount',
                hintText: '18.00',
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () {
              final title = nameController.text.trim();
              final pharmacy = pharmacyController.text.trim();
              final amount = double.tryParse(amountController.text.trim());
              if (title.isEmpty || amount == null) return;
              Navigator.pop(
                context,
                PurchaseRecord(
                  id: DateTime.now().millisecondsSinceEpoch.toString(),
                  title: title,
                  pharmacy: pharmacy.isEmpty ? 'Pharmacy' : pharmacy,
                  amount: amount,
                  purchasedDate: 'Purchased Dec  29, 2026',
                  statusChip: 'Exp Dec 2027',
                ),
              );
            },
            style: FilledButton.styleFrom(backgroundColor: _tealDark),
            child: const Text('Save'),
          ),
        ],
      ),
    );

    if (created != null) {
      setState(() => _orders.insert(0, created));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(18, 16, 18, 28),
          children: [
            _buildHeader(context),
            const SizedBox(height: 18),
            _buildSummaryBanner(),
            const SizedBox(height: 18),
            ..._orders.map(
              (order) => Padding(
                padding: const EdgeInsets.only(bottom: 16),
                child: _buildOrderCard(order),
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
        const SizedBox(width: 14),
        const Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Purchase History',
                style: TextStyle(
                  fontSize: 25,
                  fontWeight: FontWeight.w700,
                  color: _textPrimary,
                  letterSpacing: -0.3,
                ),
              ),
              SizedBox(height: 2),
              Text(
                'Refills & pharmacy receipts',
                style: TextStyle(fontSize: 15, color: _textSecondary),
              ),
            ],
          ),
        ),
        FilledButton.icon(
          onPressed: _onAddReceipt,
          style: FilledButton.styleFrom(
            backgroundColor: _tealDark,
            foregroundColor: Colors.white,
            padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(18),
            ),
          ),
          icon: const Icon(Icons.add, size: 20),
          label: const Text(
            'Add',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
          ),
        ),
      ],
    );
  }

  Widget _buildSummaryBanner() {
    return Container(
      padding: const EdgeInsets.fromLTRB(22, 18, 22, 20),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [_tealDark, _tealGradientEnd],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(26),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Nov – Dec 2026 Total',
                  style: TextStyle(
                    fontSize: 14.5,
                    color: Color(0xFFD5EFE7),
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  '\$${_totalAmount.toStringAsFixed(2)}',
                  style: const TextStyle(
                    fontSize: 34,
                    fontWeight: FontWeight.w700,
                    color: Colors.white,
                    height: 1.05,
                    letterSpacing: -0.5,
                  ),
                ),
              ],
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              const Text(
                'Refills',
                style: TextStyle(
                  fontSize: 14.5,
                  color: Color(0xFFD5EFE7),
                  fontWeight: FontWeight.w500,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                '${_orders.length} orders',
                style: const TextStyle(
                  fontSize: 27,
                  fontWeight: FontWeight.w700,
                  color: Colors.white,
                  height: 1.05,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildOrderCard(PurchaseRecord order) {
    final Color chipBg = order.isWarningChip ? _amberBg : _greenBg;
    final Color chipFg = order.isWarningChip ? _amberText : _greenText;

    return Container(
      padding: const EdgeInsets.fromLTRB(20, 20, 20, 18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(26),
        border: Border.all(color: _cardBorder, width: 1.2),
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
                      order.title,
                      style: const TextStyle(
                        fontSize: 19,
                        fontWeight: FontWeight.w700,
                        color: _textPrimary,
                        letterSpacing: -0.2,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      order.pharmacy,
                      style: const TextStyle(
                        fontSize: 15.5,
                        color: _textSecondary,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 12),
              Text(
                '\$${order.amount.toStringAsFixed(2)}',
                style: const TextStyle(
                  fontFamily: 'monospace',
                  fontSize: 19.5,
                  fontWeight: FontWeight.w700,
                  color: _textPrimary,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          const Divider(height: 1, thickness: 1, color: _dividerColor),
          const SizedBox(height: 14),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                order.purchasedDate,
                style: const TextStyle(
                  fontFamily: 'monospace',
                  fontSize: 15,
                  color: _textSecondary,
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 15,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  color: chipBg,
                  borderRadius: BorderRadius.circular(999),
                ),
                child: Text(
                  order.statusChip,
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                    color: chipFg,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
