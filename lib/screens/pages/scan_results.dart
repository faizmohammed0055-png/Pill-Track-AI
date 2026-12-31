import 'package:flutter/material.dart';
import 'package:pill_track/navigation/app_routes.dart';

void main() {
  runApp(const PillTrackScanResultsApp());
}

class PillTrackScanResultsApp extends StatelessWidget {
  const PillTrackScanResultsApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Pill Track - AI Scan Results',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: const Color(0xFFF6F9F8),
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF066B5B),
          primary: const Color(0xFF066B5B),
        ),
      ),
      home: const AiScanResultsScreen(result: ScanResultData.sampleMetformin),
    );
  }
}

class ScanResultData {
  final int matchPercent;
  final String medicineName;
  final String formAndCount;
  final String? imageAsset;
  final String uses;
  final String activeIngredients;
  final String sideEffects;
  final String precautions;
  final String storage;
  final String manufacturer;

  const ScanResultData({
    required this.matchPercent,
    required this.medicineName,
    required this.formAndCount,
    this.imageAsset,
    required this.uses,
    required this.activeIngredients,
    required this.sideEffects,
    required this.precautions,
    required this.storage,
    required this.manufacturer,
  });

  static const sampleMetformin = ScanResultData(
    matchPercent: 96,
    medicineName: 'Metformin\nHydrochloride 500mg',
    formAndCount: 'Film-coated tablets • 30 count',
    uses:
        'Used alongside diet and exercise to help manage blood sugar levels in adults with type 2 diabetes.',
    activeIngredients: 'Metformin Hydrochloride USP 500mg per tablet.',
    sideEffects:
        'Mild nausea, stomach upset, or metallic taste (often reduced when taken with meals).',
    precautions:
        'Inform your doctor before medical imaging with contrast dye or if you have kidney conditions.',
    storage: 'Below 25°C, dry\nplace',
    manufacturer: 'Sun Pharma Ltd.',
  );
}

class AiScanResultsScreen extends StatefulWidget {
  final ScanResultData result;

  const AiScanResultsScreen({super.key, required this.result});

  @override
  State<AiScanResultsScreen> createState() => _AiScanResultsScreenState();
}

class _AiScanResultsScreenState extends State<AiScanResultsScreen> {
  static const Color _tealDark = Color(0xFF066B5B);
  static const Color _tealSoft = Color(0xFFD5EFE7);
  static const Color _cardBorder = Color(0xFFE3EAE6);
  static const Color _tileGray = Color(0xFFF1F4F2);
  static const Color _textPrimary = Color(0xFF151C1A);
  static const Color _textSecondary = Color(0xFF4F5A56);
  static const Color _amberBg = Color(0xFFFAF0D6);
  static const Color _amberBorder = Color(0xFFE2C388);
  static const Color _amberText = Color(0xFF7B3F06);

  bool _verified = false;

  @override
  Widget build(BuildContext context) {
    final r = widget.result;

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: ListView(
                padding: const EdgeInsets.fromLTRB(18, 12, 18, 16),
                children: [
                  _buildTopBar(context, r.matchPercent),
                  const SizedBox(height: 18),
                  _buildDisclaimerCard(),
                  const SizedBox(height: 16),
                  _buildRecognizedCard(r),
                  const SizedBox(height: 16),
                  _buildVerifiedInfoCard(r),
                ],
              ),
            ),
            _buildBottomActions(context),
          ],
        ),
      ),
    );
  }

  Widget _buildTopBar(BuildContext context, int matchPercent) {
    return Row(
      children: [
        Container(
          width: 50,
          height: 50,
          decoration: BoxDecoration(
            color: Colors.white,
            shape: BoxShape.circle,
            border: Border.all(color: _cardBorder),
          ),
          child: IconButton(
            onPressed: () =>
                Navigator.pushReplacementNamed(context, AppRoutes.scanner),
            icon: const Icon(Icons.arrow_back, color: _textPrimary, size: 22),
          ),
        ),
        const SizedBox(width: 14),
        const Expanded(
          child: Text(
            'AI Scan Results',
            style: TextStyle(
              fontSize: 23,
              fontWeight: FontWeight.w700,
              color: _textPrimary,
              letterSpacing: -0.3,
            ),
          ),
        ),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
          decoration: BoxDecoration(
            color: _tealSoft,
            borderRadius: BorderRadius.circular(999),
          ),
          child: Text(
            '$matchPercent% Match',
            style: const TextStyle(
              fontSize: 13.5,
              fontWeight: FontWeight.w700,
              color: _tealDark,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildDisclaimerCard() {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: _amberBg,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: _amberBorder, width: 1.3),
      ),
      child: const Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: EdgeInsets.only(top: 2),
            child: Icon(Icons.shield_outlined, color: _amberText, size: 22),
          ),
          SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Not Medical Advice',
                  style: TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.w700,
                    color: _amberText,
                  ),
                ),
                SizedBox(height: 5),
                Text(
                  'AI scan information is for general reference only. Always verify medicine name, dosage, and instructions with a licensed pharmacist or doctor.',
                  style: TextStyle(
                    fontSize: 15,
                    color: _amberText,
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

  Widget _buildRecognizedCard(ScanResultData r) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(26),
        border: Border.all(color: _cardBorder, width: 1.1),
      ),
      child: Column(
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Reserved slot for optional scanned box thumbnail
              const SizedBox(width: 96, height: 84),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Recognized Medicine',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w700,
                        color: _tealDark,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      r.medicineName,
                      style: const TextStyle(
                        fontSize: 23,
                        fontWeight: FontWeight.w700,
                        color: _textPrimary,
                        height: 1.18,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      r.formAndCount,
                      style: const TextStyle(
                        fontSize: 14.5,
                        color: _textSecondary,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          InkWell(
            onTap: () => setState(() => _verified = !_verified),
            borderRadius: BorderRadius.circular(18),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
              decoration: BoxDecoration(
                color: _tileGray,
                borderRadius: BorderRadius.circular(18),
                border: Border.all(
                  color: _verified ? _tealDark : _cardBorder,
                  width: _verified ? 1.5 : 1.0,
                ),
              ),
              child: Row(
                children: [
                  SizedBox(
                    width: 24,
                    height: 24,
                    child: Checkbox(
                      value: _verified,
                      activeColor: _tealDark,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(6),
                      ),
                      onChanged: (value) {
                        setState(() => _verified = value ?? false);
                      },
                    ),
                  ),
                  const SizedBox(width: 12),
                  const Expanded(
                    child: Text(
                      'I have verified this matches my packaging',
                      style: TextStyle(
                        fontSize: 15.5,
                        fontWeight: FontWeight.w600,
                        color: _textPrimary,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildVerifiedInfoCard(ScanResultData r) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(26),
        border: Border.all(color: _cardBorder, width: 1.1),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Verified General Information',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w700,
              color: _textPrimary,
            ),
          ),
          const SizedBox(height: 16),
          const _InfoHeading('Uses'),
          const SizedBox(height: 4),
          Text(r.uses, style: _bodyStyle()),
          const SizedBox(height: 16),
          const _InfoHeading('Active Ingredients'),
          const SizedBox(height: 4),
          Text(r.activeIngredients, style: _bodyStyle()),
          const SizedBox(height: 16),
          const _InfoHeading('Common Side Effects'),
          const SizedBox(height: 4),
          Text(r.sideEffects, style: _bodyStyle()),
          const SizedBox(height: 16),
          const _InfoHeading('Precautions'),
          const SizedBox(height: 4),
          Text(r.precautions, style: _bodyStyle()),
          const SizedBox(height: 18),
          Row(
            children: [
              Expanded(
                child: _MetaTile(label: 'Storage', value: r.storage),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _MetaTile(label: 'Manufacturer', value: r.manufacturer),
              ),
            ],
          ),
        ],
      ),
    );
  }

  TextStyle _bodyStyle() =>
      const TextStyle(fontSize: 16, color: _textSecondary, height: 1.42);

  Widget _buildBottomActions(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(18, 10, 18, 16),
      decoration: const BoxDecoration(
        color: Color(0xFFF6F9F8),
        border: Border(top: BorderSide(color: _cardBorder)),
      ),
      child: Row(
        children: [
          Expanded(
            child: SizedBox(
              height: 54,
              child: OutlinedButton.icon(
                onPressed: () => Navigator.maybePop(context),
                style: OutlinedButton.styleFrom(
                  backgroundColor: Colors.white,
                  foregroundColor: _textPrimary,
                  side: const BorderSide(color: Color(0xFFD4DDD8), width: 1.2),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(18),
                  ),
                ),
                icon: const Icon(Icons.refresh_rounded, size: 20),
                label: const Text(
                  'Rescan',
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
                onPressed: _verified
                    ? () => Navigator.pushNamed(context, AppRoutes.addMedicine)
                    : null,
                style: FilledButton.styleFrom(
                  backgroundColor: _tealDark,
                  disabledBackgroundColor: _tealDark.withValues(alpha: 0.35),
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(18),
                  ),
                ),
                icon: const Icon(Icons.add_circle_outline, size: 20),
                label: const Text(
                  'Add Medicine',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _InfoHeading extends StatelessWidget {
  final String text;
  const _InfoHeading(this.text);

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: const TextStyle(
        fontSize: 14.5,
        fontWeight: FontWeight.w700,
        color: Color(0xFF066B5B),
      ),
    );
  }
}

class _MetaTile extends StatelessWidget {
  final String label;
  final String value;

  const _MetaTile({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFFF1F4F2),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: const TextStyle(fontSize: 13.5, color: Color(0xFF5A6561)),
          ),
          const SizedBox(height: 4),
          Text(
            value,
            style: const TextStyle(
              fontSize: 15.5,
              fontWeight: FontWeight.w700,
              color: Color(0xFF151C1A),
              height: 1.32,
            ),
          ),
        ],
      ),
    );
  }
}
