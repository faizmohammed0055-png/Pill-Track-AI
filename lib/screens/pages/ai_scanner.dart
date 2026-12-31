import 'package:flutter/material.dart';
import 'package:pill_track/navigation/app_routes.dart';

void main() {
  runApp(const PillTrackScannerApp());
}

class PillTrackScannerApp extends StatelessWidget {
  const PillTrackScannerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Pill Track - AI Medicine Scanner',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xFF0E1311),
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF0F8A73),
          brightness: Brightness.dark,
          primary: const Color(0xFF17A88C),
        ),
      ),
      home: const AiMedicineScannerScreen(),
    );
  }
}

class AiMedicineScannerScreen extends StatefulWidget {
  const AiMedicineScannerScreen({super.key});

  @override
  State<AiMedicineScannerScreen> createState() =>
      _AiMedicineScannerScreenState();
}

class _AiMedicineScannerScreenState extends State<AiMedicineScannerScreen>
    with SingleTickerProviderStateMixin {
  static const Color _bgDark = Color(0xFF0E1311);
  static const Color _panelDark = Color(0xFF141B18);
  static const Color _pillDark = Color(0xFF232B28);
  static const Color _tealOuter = Color(0xFF0A6E5C);
  static const Color _tealDashed = Color(0xFF39A993);
  static const Color _tealBracket = Color(0xFF0D8B74);
  static const Color _textPrimary = Color(0xFFF3F6F5);
  static const Color _textMuted = Color(0xFF9AA5A0);

  bool _flashOn = false;
  bool _isScanning = false;

  Future<void> _triggerScan() async {
    if (_isScanning) return;
    setState(() => _isScanning = true);
    await Future<void>.delayed(const Duration(milliseconds: 900));
    if (!mounted) return;
    setState(() => _isScanning = false);
    Navigator.pushNamed(context, AppRoutes.scanResults);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _bgDark,
      body: SafeArea(
        bottom: false,
        child: Column(
          children: [
            _buildTopBar(context),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(22, 16, 22, 18),
                child: Column(
                  children: [
                    Expanded(child: _buildScannerFrame()),
                    const SizedBox(height: 22),
                    const Text(
                      'Recognizes packaging name, strength, ingredients, and\nexpiry date. Always verify with your pharmacist.',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 15,
                        color: _textMuted,
                        height: 1.45,
                      ),
                    ),
                    const SizedBox(height: 10),
                  ],
                ),
              ),
            ),
            _buildBottomDock(context),
          ],
        ),
      ),
    );
  }

  Widget _buildTopBar(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 14, 20, 10),
      child: Row(
        children: [
          _CircleActionButton(
            icon: Icons.close,
            onTap: () => Navigator.maybePop(context),
          ),
          const Expanded(
            child: Text(
              'AI Medicine Scanner',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 21,
                fontWeight: FontWeight.w700,
                color: _textPrimary,
                letterSpacing: -0.2,
              ),
            ),
          ),
          _CircleActionButton(
            icon: _flashOn ? Icons.flash_on : Icons.flash_off,
            active: _flashOn,
            onTap: () => setState(() => _flashOn = !_flashOn),
          ),
        ],
      ),
    );
  }

  Widget _buildScannerFrame() {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: const Color(0xFF0A0E0C),
        borderRadius: BorderRadius.circular(32),
        border: Border.all(color: _tealOuter, width: 3),
      ),
      child: Stack(
        alignment: Alignment.center,
        children: [
          // Replace with CameraPreview(controller) when integrating `camera`
          Positioned.fill(
            child: Padding(
              padding: const EdgeInsets.all(14),
              child: CustomPaint(
                painter: _ScannerGuidePainter(
                  dashColor: _tealDashed,
                  bracketColor: _tealBracket,
                ),
              ),
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 14),
            decoration: BoxDecoration(
              color: const Color(0xFF141B18).withValues(alpha: 0.92),
              borderRadius: BorderRadius.circular(999),
              border: Border.all(color: Colors.white.withValues(alpha: 0.08)),
            ),
            child: Text(
              _isScanning
                  ? 'Reading label...'
                  : 'Align medicine box or label inside frame',
              style: const TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w500,
                color: _textPrimary,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBottomDock(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.fromLTRB(
        20,
        18,
        20,
        18 + MediaQuery.of(context).padding.bottom,
      ),
      decoration: BoxDecoration(
        color: _panelDark,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(30)),
        border: Border(
          top: BorderSide(color: Colors.white.withValues(alpha: 0.08)),
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          _DockPillButton(
            icon: Icons.photo_library_outlined,
            label: 'Upload',
            onTap: _triggerScan,
          ),
          GestureDetector(
            onTap: _triggerScan,
            child: Container(
              width: 82,
              height: 82,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: _tealOuter.withValues(alpha: 0.35),
                border: Border.all(color: _tealBracket, width: 3.5),
              ),
              child: Center(
                child: Container(
                  width: 66,
                  height: 66,
                  decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                    color: _tealBracket,
                  ),
                  child: _isScanning
                      ? const Padding(
                          padding: EdgeInsets.all(18),
                          child: CircularProgressIndicator(
                            strokeWidth: 2.8,
                            color: Colors.white,
                          ),
                        )
                      : const Icon(
                          Icons.qr_code_scanner,
                          color: Colors.white,
                          size: 32,
                        ),
                ),
              ),
            ),
          ),
          _DockPillButton(
            icon: Icons.edit_note_rounded,
            label: 'Manual',
            onTap: () => Navigator.pushNamed(context, AppRoutes.addMedicine),
          ),
        ],
      ),
    );
  }
}

class _CircleActionButton extends StatelessWidget {
  final IconData icon;
  final bool active;
  final VoidCallback onTap;

  const _CircleActionButton({
    required this.icon,
    this.active = false,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 56,
      height: 56,
      decoration: BoxDecoration(
        color: active ? const Color(0xFF0F5E4F) : const Color(0xFF232B28),
        shape: BoxShape.circle,
      ),
      child: IconButton(
        onPressed: onTap,
        icon: Icon(icon, color: Colors.white, size: 24),
      ),
    );
  }
}

class _DockPillButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;

  const _DockPillButton({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: _AiMedicineScannerScreenState._pillDark,
      borderRadius: BorderRadius.circular(20),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(20),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(icon, color: Colors.white, size: 20),
              const SizedBox(width: 10),
              Text(
                label,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: Colors.white,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ScannerGuidePainter extends CustomPainter {
  final Color dashColor;
  final Color bracketColor;

  const _ScannerGuidePainter({
    required this.dashColor,
    required this.bracketColor,
  });

  @override
  void paint(Canvas canvas, Size size) {
    const double radius = 24;
    const double dashLength = 7;
    const double gapLength = 7;

    final rrect = RRect.fromRectAndRadius(
      Offset.zero & size,
      const Radius.circular(radius),
    );
    final path = Path()..addRRect(rrect);

    final dashPaint = Paint()
      ..color = dashColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.4;

    for (final metric in path.computeMetrics()) {
      double distance = 0;
      while (distance < metric.length) {
        final next = (distance + dashLength).clamp(0.0, metric.length);
        canvas.drawPath(metric.extractPath(distance, next), dashPaint);
        distance += dashLength + gapLength;
      }
    }

    final bracketPaint = Paint()
      ..color = bracketColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = 5.5
      ..strokeCap = StrokeCap.round;

    const double inset = 22;
    const double arm = 36;

    // Top-left
    canvas.drawPath(
      Path()
        ..moveTo(inset, inset + arm)
        ..lineTo(inset, inset)
        ..lineTo(inset + arm, inset),
      bracketPaint,
    );
    // Top-right
    canvas.drawPath(
      Path()
        ..moveTo(size.width - inset - arm, inset)
        ..lineTo(size.width - inset, inset)
        ..lineTo(size.width - inset, inset + arm),
      bracketPaint,
    );
    // Bottom-left
    canvas.drawPath(
      Path()
        ..moveTo(inset, size.height - inset - arm)
        ..lineTo(inset, size.height - inset)
        ..lineTo(inset + arm, size.height - inset),
      bracketPaint,
    );
    // Bottom-right
    canvas.drawPath(
      Path()
        ..moveTo(size.width - inset - arm, size.height - inset)
        ..lineTo(size.width - inset, size.height - inset)
        ..lineTo(size.width - inset, size.height - inset - arm),
      bracketPaint,
    );
  }

  @override
  bool shouldRepaint(covariant _ScannerGuidePainter oldDelegate) {
    return oldDelegate.dashColor != dashColor ||
        oldDelegate.bracketColor != bracketColor;
  }
}
