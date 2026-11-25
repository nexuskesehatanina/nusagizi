import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nusagizi/features/mother/growth/data/models/bb_sub_page_config.dart';
import 'package:nusagizi/features/mother/growth/domain/entities/growth_record_entity.dart';
import 'package:nusagizi/features/mother/growth/presentation/widgets/chart_card_common.dart';
import 'package:nusagizi/features/mother/growth/presentation/widgets/chart_info_bottom_sheet.dart';
import 'package:nusagizi/features/mother/growth/presentation/widgets/growth_chart_content.dart';
import 'package:nusagizi/features/mother/home/domain/entities/child_header_entity.dart';

class ChartHeightCard extends StatelessWidget {
  final GrowthRecord latest;
  final ChildHeaderEntity profile;
  final List<GrowthRecord> history;
  final String childId;

  const ChartHeightCard({
    super.key,
    required this.latest,
    required this.profile,
    required this.history,
    required this.childId,
  });

  static const _accentColor = Color(0xFF00A735);

  @override
  Widget build(BuildContext context) {
    final cfg = BbSubPageConfig(
      title: 'Tinggi Badan Sesuai Usia',
      subtitle: '${latest.height.toInt()} cm / ${profile.age}',
      graficLabel: 'Grafik WHO',
      yAxisLabel: 'Tinggi (cm)',
      analysisType: 'height_for_age',
      childId: childId,
      gender: profile.gender,
      rangeConfigs: const {
        ChartRange.zeroToTwentyFourMonths: ChartAxisConfig(
          minX: 0,
          maxX: 24,
          intervalX: 2,
          minY: 45,
          maxY: 95,
          intervalY: 5,
          xAxisLabel: 'Usia (bulan)',
          isMonths: true,
        ),
        ChartRange.twentyFourToSixtyMonths: ChartAxisConfig(
          minX: 24,
          maxX: 60,
          intervalX: 2,
          minY: 80,
          maxY: 125,
          intervalY: 5,
          xAxisLabel: 'Usia (bulan)',
          isMonths: true,
        ),
      },
    );

    return ChartCardShell(
      header: Padding(
        padding: EdgeInsets.fromLTRB(16.w, 16.h, 16.w, 0),
        child: ChartCardTitle(
          title: cfg.title,
          subtitle: cfg.subtitle,
          infoContent: ChartInfoContent(
            title: 'Tinggi Badan sesuai Usia (TB/U)',
            paragraphs: const [
              'Grafik ini menunjukkan tinggi badan si kecil dibandingkan standar WHO untuk usianya. Tinggi badan mencerminkan pertumbuhan jangka panjang (kronis).',
            ],
            boldTexts: const ['pertumbuhan jangka panjang'],
            categories: const [
              ChartCategory('Sangat Pendek', '< -3 SD', Color(0xFFFB2C36)),
              ChartCategory(
                'Pendek (Stunting)',
                '-3 s/d -2 SD',
                Color(0xFFE17100),
              ),
              ChartCategory('Normal✓', '-2 s/d +3 SD', Color(0xFF2BB673)),
              ChartCategory('Tinggi', '> +3 SD', Color(0xFF2B7FFF)),
            ],
          ),
        ),
      ),
      // Tinggi card mengikuti plot yang dihitung GrowthChartContent.
      chart: Padding(
        padding: EdgeInsets.all(16.w),
        child: GrowthChartContent(
          config: cfg,
          childName: profile.name,
          birthDate: profile.birthDate,
          accentColor: _accentColor,
        ),
      ),
    );
  }
}
