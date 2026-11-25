import 'package:nusagizi/features/mother/growth/presentation/widgets/growth_chart_content.dart'
    show ChartRange;

class ChartAxisConfig {
  final double minX;
  final double maxX;
  final double intervalX;
  final double minY;
  final double maxY;
  final double intervalY;
  final String xAxisLabel;
  final bool isMonths;

  const ChartAxisConfig({
    required this.minX,
    required this.maxX,
    required this.intervalX,
    required this.minY,
    required this.maxY,
    required this.intervalY,
    required this.xAxisLabel,
    this.isMonths = false,
  });
}

class BbSubPageConfig {
  final String title;
  final String subtitle;
  final String graficLabel;
  final String yAxisLabel;
  final bool hasAgeDropdown;
  final Map<ChartRange, ChartAxisConfig> rangeConfigs;
  final String? analysisType;
  final String? childId;
  final String? gender;

  const BbSubPageConfig({
    required this.title,
    required this.subtitle,
    required this.graficLabel,
    required this.yAxisLabel,
    this.hasAgeDropdown = true,
    required this.rangeConfigs,
    this.analysisType,
    this.childId,
    this.gender,
  });
}
