import 'package:flutter/material.dart';

void main() {
  runApp(const PillTrackHistoryApp());
}

class PillTrackHistoryApp extends StatelessWidget {
  const PillTrackHistoryApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Pill Track - History & Reports',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: const Color(0xFFF6F9F8),
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF066B5B),
          primary: const Color(0xFF066B5B),
        ),
      ),
      home: const HistoryReportsScreen(),
    );
  }
}

enum ReportRange { last7Days, last30Days }

class BarMetric {
  final String label;
  final String? topValue;
  final double ratio;
  final bool isHealthy;

  const BarMetric({
    required this.label,
    this.topValue,
    required this.ratio,
    required this.isHealthy,
  });
}

class MedicineAdherence {
  final String name;
  final int percent;
  final String countText;
  final bool isHealthy;

  const MedicineAdherence({
    required this.name,
    required this.percent,
    required this.countText,
    required this.isHealthy,
  });
}

class MissedDoseRecord {
  final String medicineName;
  final String timestamp;

  const MissedDoseRecord({
    required this.medicineName,
    required this.timestamp,
  });
}

class HistoryReportsScreen extends StatefulWidget {
  const HistoryReportsScreen({super.key});

  @override
  State<HistoryReportsScreen> createState() => _HistoryReportsScreenState();
}

class _HistoryReportsScreenState extends State<HistoryReportsScreen> {
  static const Color _tealDark = Color(0xFF066B5B);
  static const Color _amberBar = Color(0xFFB3560A);
  static const Color _surfaceGray = Color(0xFFECEFED);
  static const Color _cardBorder = Color(0xFFE3EAE6);
  static const Color _textPrimary = Color(0xFF151C1A);
  static const Color _textSecondary = Color(0xFF5A6561);
  static const Color _greenBg = Color(0xFFDCF5E7);
  static const Color _redBg = Color(0xFFFDE8E6);
  static const Color _redBorder = Color(0xFFE5B4B0);
  static const Color _redText = Color(0xFFC92A2A);

  ReportRange _range = ReportRange.last30Days;

  static const List<BarMetric> _weeklyBars = [
    BarMetric(label: 'Wk 1', topValue: '93%', ratio: 0.93, isHealthy: true),
    BarMetric(label: 'Wk 2', topValue: '89%', ratio: 0.89, isHealthy: false),
    BarMetric(label: 'Wk 3', topValue: '88%', ratio: 0.88, isHealthy: false),
    BarMetric(label: 'Wk 4', topValue: '94%', ratio: 0.94, isHealthy: true),
  ];

  static const List<BarMetric> _dailyBars = [
    BarMetric(label: 'M', ratio: 1.0, isHealthy: true),
    BarMetric(label: 'T', ratio: 1.0, isHealthy: true),
    BarMetric(label: 'W', ratio: 0.86, isHealthy: false),
    BarMetric(label: 'T', ratio: 1.0, isHealthy: true),
    BarMetric(label: 'F', ratio: 1.0, isHealthy: true),
    BarMetric(label: 'S', ratio: 1.0, isHealthy: true),
    BarMetric(label: 'S', ratio: 0.86, isHealthy: false),
  ];

  static const List<MedicineAdherence> _byMedicine = [
    MedicineAdherence(
      name: 'Metformin 500mg',
      percent: 97,
      countText: '(58/60)',
      isHealthy: true,
    ),
    MedicineAdherence(
      name: 'Lisinopril 10mg',
      percent: 93,
      countText: '(28/30)',
      isHealthy: true,
    ),
    MedicineAdherence(
      name: 'Atorvastatin 20mg',
      percent: 87,
      countText: '(26/30)',
      isHealthy: false,
    ),
  ];

  static const List<MissedDoseRecord> _recentMissed30 = [
    MissedDoseRecord(
      medicineName: 'Atorvastatin 20mg',
      timestamp: 'Nov 30  •  09:00 PM',
    ),
    MissedDoseRecord(
      medicineName: 'Vitamin D3 2000 IU',
      timestamp: 'Nov 27  •  08:30 AM',
    ),
    MissedDoseRecord(
      medicineName: 'Lisinopril 10mg',
      timestamp: 'Nov 19  •  08:00 AM',
    ),
  ];

  static const List<MissedDoseRecord> _missed7 = [
    MissedDoseRecord(
      medicineName: 'Atorvastatin 20mg',
      timestamp: 'Nov 30  •  09:00 PM',
    ),
    MissedDoseRecord(
      medicineName: 'Vitamin D3 2000 IU',
      timestamp: 'Nov 27  •  08:30 AM',
    ),
  ];

  bool get _is30Days => _range == ReportRange.last30Days;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(18, 16, 18, 28),
          children: [
            _buildHeader(context),
            const SizedBox(height: 18),
            _buildRangeToggle(),
            const SizedBox(height: 18),
            _buildAdherenceCard(),
            if (_is30Days) ...[
              const SizedBox(height: 18),
              _buildByMedicineCard(),
            ],
            const SizedBox(height: 18),
            _buildMissedDosesCard(),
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
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'History & Reports',
              style: TextStyle(
                fontSize: 25,
                fontWeight: FontWeight.w700,
                color: _textPrimary,
                letterSpacing: -0.3,
              ),
            ),
            const SizedBox(height: 2),
            Text(
              _is30Days
                  ? 'Last 30 days • Nov 5 – Dec 4, 2026'
                  : 'Adherence & missed dose summary',
              style: const TextStyle(fontSize: 15, color: _textSecondary),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildRangeToggle() {
    return Container(
      padding: const EdgeInsets.all(5),
      decoration: BoxDecoration(
        color: _surfaceGray,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        children: [
          _RangeTab(
            label: 'Last 7 Days',
            selected: !_is30Days,
            onTap: () => setState(() => _range = ReportRange.last7Days),
          ),
          _RangeTab(
            label: 'Last 30 Days',
            selected: _is30Days,
            onTap: () => setState(() => _range = ReportRange.last30Days),
          ),
        ],
      ),
    );
  }

  Widget _buildAdherenceCard() {
    final String heading =
        _is30Days ? '30-Day Adherence' : 'Overall Adherence';
    final String percentText = _is30Days ? '91%' : '94%';
    final String takenCount = _is30Days ? '109' : '26';
    final String missedCount = _is30Days ? '11' : '2';

    return _SectionCard(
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
                      heading,
                      style: const TextStyle(
                        fontSize: 16,
                        color: _textSecondary,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      percentText,
                      style: const TextStyle(
                        fontSize: 38,
                        fontWeight: FontWeight.w700,
                        color: _tealDark,
                        height: 1.05,
                      ),
                    ),
                  ],
                ),
              ),
              _StatPill(
                value: takenCount,
                label: 'Taken',
                bgColor: _greenBg,
                textColor: _tealDark,
              ),
              const SizedBox(width: 10),
              _StatPill(
                value: missedCount,
                label: 'Missed',
                bgColor: _redBg,
                textColor: _redText,
              ),
            ],
          ),
          const SizedBox(height: 22),
          const Divider(height: 1, color: _cardBorder),
          const SizedBox(height: 20),
          _is30Days ? _buildWeeklyBars() : _buildDailyBars(),
        ],
      ),
    );
  }

  Widget _buildWeeklyBars() {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: _weeklyBars.map((bar) {
        final color = bar.isHealthy ? _tealDark : _amberBar;
        return Expanded(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 5),
            child: Column(
              children: [
                Text(
                  bar.topValue ?? '',
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: _textSecondary,
                  ),
                ),
                const SizedBox(height: 8),
                Container(
                  height: 92 * bar.ratio,
                  decoration: BoxDecoration(
                    color: color,
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  bar.label,
                  style: const TextStyle(fontSize: 14, color: _textSecondary),
                ),
              ],
            ),
          ),
        );
      }).toList(),
    );
  }

  Widget _buildDailyBars() {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: _dailyBars.map((bar) {
        final color = bar.isHealthy ? _tealDark : _amberBar;
        return Expanded(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 3),
            child: Column(
              children: [
                Container(
                  height: 112 * bar.ratio,
                  decoration: BoxDecoration(
                    color: color,
                    borderRadius: const BorderRadius.vertical(
                      top: Radius.circular(10),
                      bottom: Radius.circular(3),
                    ),
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  bar.label,
                  style: const TextStyle(fontSize: 15, color: _textSecondary),
                ),
              ],
            ),
          ),
        );
      }).toList(),
    );
  }

  Widget _buildByMedicineCard() {
    return _SectionCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'By Medicine (30 Days)',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w700,
              color: _textPrimary,
            ),
          ),
          const SizedBox(height: 18),
          for (int i = 0; i < _byMedicine.length; i++) ...[
            if (i > 0) const SizedBox(height: 18),
            _MedicineBarRow(item: _byMedicine[i]),
          ],
        ],
      ),
    );
  }

  Widget _buildMissedDosesCard() {
    final records = _is30Days ? _recentMissed30 : _missed7;
    final title = _is30Days
        ? 'Recent Missed (11 Total)'
        : 'Missed Doses (${records.length})';

    return _SectionCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w700,
              color: _textPrimary,
            ),
          ),
          const SizedBox(height: 16),
          for (int i = 0; i < records.length; i++) ...[
            if (i > 0) const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
              decoration: BoxDecoration(
                color: const Color(0xFFFDF3F2),
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: _redBorder, width: 1.1),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          records[i].medicineName,
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w700,
                            color: _textPrimary,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          records[i].timestamp,
                          style: const TextStyle(
                            fontFamily: 'monospace',
                            fontSize: 14.5,
                            color: _redText,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 8,
                    ),
                    decoration: BoxDecoration(
                      color: _redBg,
                      borderRadius: BorderRadius.circular(999),
                    ),
                    child: const Text(
                      'Missed',
                      style: TextStyle(
                        fontSize: 14.5,
                        fontWeight: FontWeight.w700,
                        color: _redText,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }
}

class _RangeTab extends StatelessWidget {
  final String label;
  final bool selected;
  final VoidCallback onTap;

  const _RangeTab({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 180),
          padding: const EdgeInsets.symmetric(vertical: 14),
          decoration: BoxDecoration(
            color: selected ? Colors.white : Colors.transparent,
            borderRadius: BorderRadius.circular(16),
            boxShadow: selected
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
              fontSize: 16,
              fontWeight: FontWeight.w700,
              color: selected
                  ? const Color(0xFF066B5B)
                  : const Color(0xFF4B5552),
            ),
          ),
        ),
      ),
    );
  }
}

class _StatPill extends StatelessWidget {
  final String value;
  final String label;
  final Color bgColor;
  final Color textColor;

  const _StatPill({
    required this.value,
    required this.label,
    required this.bgColor,
    required this.textColor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 78,
      padding: const EdgeInsets.symmetric(vertical: 12),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Column(
        children: [
          Text(
            value,
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.w700,
              color: textColor,
              height: 1.05,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            label,
            style: TextStyle(
              fontSize: 13.5,
              fontWeight: FontWeight.w600,
              color: textColor,
            ),
          ),
        ],
      ),
    );
  }
}

class _MedicineBarRow extends StatelessWidget {
  final MedicineAdherence item;

  const _MedicineBarRow({required this.item});

  @override
  Widget build(BuildContext context) {
    final color = item.isHealthy
        ? const Color(0xFF066B5B)
        : const Color(0xFFB3560A);

    return Column(
      children: [
        Row(
          children: [
            Expanded(
              child: Text(
                item.name,
                style: const TextStyle(
                  fontSize: 17.5,
                  fontWeight: FontWeight.w700,
                  color: Color(0xFF151C1A),
                ),
              ),
            ),
            Text(
              '${item.percent}%  ',
              style: TextStyle(
                fontFamily: 'monospace',
                fontSize: 15,
                fontWeight: FontWeight.w700,
                color: color,
              ),
            ),
            Text(
              item.countText,
              style: TextStyle(
                fontFamily: 'monospace',
                fontSize: 14.5,
                color: color,
              ),
            ),
          ],
        ),
        const SizedBox(height: 10),
        ClipRRect(
          borderRadius: BorderRadius.circular(999),
          child: LinearProgressIndicator(
            value: (item.percent / 100).clamp(0.0, 1.0),
            minHeight: 8,
            backgroundColor: const Color(0xFFECEFED),
            valueColor: AlwaysStoppedAnimation<Color>(color),
          ),
        ),
      ],
    );
  }
}

class _SectionCard extends StatelessWidget {
  final Widget child;
  const _SectionCard({required this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(28),
        border: Border.all(color: const Color(0xFFE3EAE6), width: 1.1),
      ),
      child: child,
    );
  }
}
