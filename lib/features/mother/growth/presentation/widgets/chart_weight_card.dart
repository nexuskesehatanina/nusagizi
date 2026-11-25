import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nusagizi/features/mother/growth/data/models/bb_sub_page_config.dart';
import 'package:nusagizi/features/mother/growth/domain/entities/growth_record_entity.dart';
import 'package:nusagizi/features/mother/growth/presentation/widgets/chart_card_common.dart';
import 'package:nusagizi/features/mother/growth/presentation/widgets/growth_chart_content.dart';
import 'package:nusagizi/features/mother/growth/presentation/widgets/chart_info_bottom_sheet.dart';
import 'package:nusagizi/features/mother/home/domain/entities/child_header_entity.dart';

class ChartWeightCard extends StatefulWidget {
  final Color accentColor;
  final GrowthRecord latest;
  final ChildHeaderEntity profile;
  final List<GrowthRecord> history;

  final int bbSubPage;
  final PageController bbPageController;
  final ValueChanged<int> onPageChanged;
  final VoidCallback onPrev;
  final VoidCallback onNext;
  final String childId;

  const ChartWeightCard({
    super.key,
    required this.latest,
    required this.profile,
    required this.history,
    required this.bbSubPage,
    required this.bbPageController,
    required this.onPageChanged,
    required this.onPrev,
    required this.onNext,
    required this.accentColor,
    required this.childId,
  });

  @override
  State<ChartWeightCard> createState() => _ChartWeightCardState();
}

class _ChartWeightCardState extends State<ChartWeightCard> {
  static const _subPageCount = 3;
  ChartRange _bodyMeasurementRange = ChartRange.zeroToTwentyFourMonths;

  String get _bodyMeasurementLabel => switch (_bodyMeasurementRange) {
    ChartRange.zeroToTwentyFourMonths => 'Panjang Badan',
    ChartRange.twentyFourToSixtyMonths => 'Tinggi Badan',
  };

  GrowthRecord get latest => widget.latest;
  ChildHeaderEntity get profile => widget.profile;
  Color get accentColor => widget.accentColor;
  String get childId => widget.childId;

  @override
  Widget build(BuildContext context) {
    final subPages = _buildSubPages();
    final cfg = subPages[widget.bbSubPage];

    return ChartCardShell(
      header: Column(
        children: [
          // Judul & chevron navigasi sub-halaman
          Padding(
            padding: EdgeInsets.fromLTRB(12.w, 16.h, 12.w, 0),
            child: Row(
              children: [
                Visibility(
                  visible: widget.bbSubPage > 0,
                  maintainSize: true,
                  maintainAnimation: true,
                  maintainState: true,
                  child: GestureDetector(
                    onTap: () => widget.onPrev(),
                    child: Icon(
                      Icons.chevron_left,
                      size: 20.sp,
                      color: Colors.black54,
                    ),
                  ),
                ),
                Expanded(
                  child: ChartCardTitle(
                    title: cfg.title,
                    subtitle: cfg.subtitle,
                    infoContent: _infoContentForPage(widget.bbSubPage),
                  ),
                ),
                Visibility(
                  visible: widget.bbSubPage < _subPageCount - 1,
                  maintainSize: true,
                  maintainAnimation: true,
                  maintainState: true,
                  child: GestureDetector(
                    onTap: () => widget.onNext(),
                    child: Icon(
                      Icons.chevron_right,
                      size: 20.sp,
                      color: Colors.black54,
                    ),
                  ),
                ),
              ],
            ),
          ),
          // Dot indicator sub-halaman
          SizedBox(height: 8.h),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: List.generate(_subPageCount, (i) {
              final isActive = i == widget.bbSubPage;
              return AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                margin: EdgeInsets.symmetric(horizontal: 3.w),
                width: isActive ? 20.w : 6.w,
                height: 6.h,
                decoration: BoxDecoration(
                  color: isActive
                      ? accentColor
                      : Colors.black.withValues(alpha: 0.15),
                  borderRadius: BorderRadius.circular(3.r),
                ),
              );
            }),
          ),
        ],
      ),
      chart: AnimatedSize(
        duration: const Duration(milliseconds: 250),
        curve: Curves.easeOutCubic,
        alignment: Alignment.topCenter,
        // Hanya sub-halaman aktif yang dirender; AnimatedSize membuat tinggi
        // kartu mengikuti tinggi konten aktif, bukan anak tertinggi.
        child: Padding(
          padding: EdgeInsets.all(16.w),
          child: GrowthChartContent(
            config: subPages[widget.bbSubPage],
            childName: profile.name,
            birthDate: profile.birthDate,
            onRangeChanged: widget.bbSubPage == 1
                ? (range) => setState(() => _bodyMeasurementRange = range)
                : null,
            accentColor: accentColor,
          ),
        ),
      ),
    );
  }

  List<BbSubPageConfig> _buildSubPages() => [
    BbSubPageConfig(
      title: 'Berat Badan Sesuai Usia',
      subtitle: '${latest.weight} kg / ${profile.age}',
      graficLabel: 'Grafik WHO',
      yAxisLabel: 'Berat(kg)',
      analysisType: 'weight_for_age',
      childId: childId,
      gender: profile.gender,
      rangeConfigs: const {
        ChartRange.zeroToTwentyFourMonths: ChartAxisConfig(
          minX: 0,
          maxX: 24,
          intervalX: 2,
          minY: 2,
          maxY: 16,
          intervalY: 2,
          xAxisLabel: 'Usia (bulan)',
          isMonths: true,
        ),
        ChartRange.twentyFourToSixtyMonths: ChartAxisConfig(
          minX: 24,
          maxX: 60,
          intervalX: 2,
          minY: 8,
          maxY: 28,
          intervalY: 2,
          xAxisLabel: 'Usia (bulan)',
          isMonths: true,
        ),
      },
    ),
    BbSubPageConfig(
      title: 'Berat Badan vs $_bodyMeasurementLabel',
      subtitle: '${latest.weight} kg / ${latest.height.toInt()} cm',
      graficLabel: 'Grafik WHO',
      yAxisLabel: 'Berat(kg)',
      analysisType: 'weight_for_height',
      childId: childId,
      gender: profile.gender,
      rangeConfigs: const {
        ChartRange.zeroToTwentyFourMonths: ChartAxisConfig(
          minX: 45,
          maxX: 110,
          intervalX: 5,
          minY: 2,
          maxY: 24,
          intervalY: 2,
          xAxisLabel: 'Panjang (cm)',
        ),
        ChartRange.twentyFourToSixtyMonths: ChartAxisConfig(
          minX: 65,
          maxX: 120,
          intervalX: 5,
          minY: 2,
          maxY: 30,
          intervalY: 2,
          xAxisLabel: 'Tinggi (cm)',
        ),
      },
    ),
    BbSubPageConfig(
      title: 'Indeks Massa Tubuh Sesuai Usia',
      subtitle: '${_bmiLatest.toStringAsFixed(1)} kg/m² / ${profile.age}',
      graficLabel: 'Grafik WHO',
      yAxisLabel: 'IMT(kg/m²)',
      analysisType: 'bmi_for_age',
      childId: childId,
      gender: profile.gender,
      rangeConfigs: const {
        ChartRange.zeroToTwentyFourMonths: ChartAxisConfig(
          minX: 0,
          maxX: 24,
          intervalX: 2,
          minY: 10,
          maxY: 22,
          intervalY: 1,
          xAxisLabel: 'Usia (bulan)',
          isMonths: true,
        ),
        ChartRange.twentyFourToSixtyMonths: ChartAxisConfig(
          minX: 24,
          maxX: 60,
          intervalX: 2,
          minY: 12,
          maxY: 21,
          intervalY: 1,
          xAxisLabel: 'Usia (bulan)',
          isMonths: true,
        ),
      },
    ),
  ];

  ChartInfoContent _infoContentForPage(int page) => switch (page) {
    0 => const ChartInfoContent(
      title: 'Berat Badan sesuai Usia (BB/U)',
      paragraphs: [
        'Grafik ini membandingkan berat badan si kecil dengan standar WHO berdasarkan usianya dalam bulan.',
      ],
      categories: [
        ChartCategory(
          'Gizi Buruk',
          'Di bawah -3 SD',
          Color(0xFFFB2C36),
          backgroundColor: Color(0xFFFEF2F2),
        ),
        ChartCategory(
          'Gizi Kurang',
          '-3 SD s/d -2 SD',
          Color(0xFFE17100),
          backgroundColor: Color(0xFFFFFBEB),
        ),
        ChartCategory(
          'Gizi Baik ✓',
          '-2 SD s/d +1 SD',
          Color(0xFF2BB673),
          backgroundColor: Color(0xFFE8F7F0),
        ),
        ChartCategory(
          'Berisiko Lebih',
          '+1 SD s/d +2 SD',
          Color(0xFFE17100),
          backgroundColor: Color(0xFFFFFBEB),
        ),
        ChartCategory(
          'Gizi Lebih',
          'Di atas +2 SD',
          Color(0xFFFB2C36),
          backgroundColor: Color(0xFFFEF2F2),
        ),
      ],
      insightBoldTexts: ['Gizi Baik'],
    ),
    1 => const ChartInfoContent(
      title: 'Berat Badan vs Tinggi Badan (BB/TB)',
      paragraphs: [
        'Grafik ini mengukur proporsi tubuh — apakah berat badan si kecil sesuai dengan tinggi badannya, bukan sekadar sesuai usia.',
        'Ini lebih akurat untuk mendeteksi wasting (badan kurus tapi pendek) atau overweight secara proporsional.',
      ],
      boldTexts: ['proporsi tubuh'],
      insightBoldTexts: ['normal'],
      insightBackgroundColor: Color(0xFFE8F7F0),
      insightTextColor: Color(0xFF1A8050),
    ),
    _ => ChartInfoContent(
      title: 'Indeks Massa Tubuh sesuai Usia (IMT/U)',
      paragraphs: const [
        'IMT dihitung dari berat (kg) ÷ tinggi² (m²). Pada anak, angka ini dibandingkan dengan anak seusia karena IMT berubah seiring pertumbuhan.',
      ],
      boldTexts: const ['IMT'],
      categories: const [
        ChartCategory('Kurus', '< -2 SD', Color(0xFFE17100)),
        ChartCategory('Normal✓', '-2 SD s/d +1 SD', Color(0xFF2BB673)),
        ChartCategory('Gemuk', '+1 SD s/d +2 SD', Color(0xFFE17100)),
        ChartCategory('Obesitas', '> +2 SD', Color(0xFFFB2C36)),
      ],
    ),
  };

  // ─── Helpers ──────────────────────────────────────────────────────────────

  double get _bmiLatest {
    final heightInMeters = latest.height / 100;
    return latest.weight / (heightInMeters * heightInMeters);
  }
}
