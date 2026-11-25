import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter/services.dart';
import 'package:nusagizi/features/mother/growth/data/models/bb_sub_page_config.dart';
import 'package:nusagizi/features/mother/growth/presentation/cubit/growth_analyses_cubit.dart';
import 'package:nusagizi/features/mother/growth/presentation/cubit/growth_analyses_state.dart';

import 'package:nusagizi/core/utils/date_formatter.dart';

/// Immutable WHO tables; cached independently of the selected child's data.
class GrowthStandardRepository {
  static final Map<String, Future<List<List<FlSpot>>>> _cache = {};

  static Future<List<List<FlSpot>>> load(
    String type,
    String gender,
    bool older,
  ) {
    final sex = switch (gender.toLowerCase()) {
      'male' => 'boys',
      'female' => 'girls',
      _ => throw FormatException('Jenis kelamin anak tidak valid'),
    };
    final period = older ? '2_5' : '0_2';
    final path = switch (type) {
      'weight_for_age' => 'berat_sesuai_usia/wfa_${sex}_0_5.csv',
      'height_for_age' =>
        'panjang_&_tinggi_sesuai_usia/lhfa_${sex}_${period}_SD.csv',
      'weight_for_height' =>
        'berat_vs_panjang_&_tinggi/${older ? 'wfh' : 'wfl'}_${sex}_$period.csv',
      'bmi_for_age' =>
        'imt_sesuai_usia/bmi_${sex}_${older ? '2-to-5-years_zscores' : '0-to-2-years_zscores'}.csv',
      _ => throw FormatException('Standar WHO tidak tersedia'),
    };
    return _cache.putIfAbsent(path, () async {
      try {
        final text = await rootBundle.loadString(
          'assets/data/growth_standards/$path',
        );
        return parse(text);
      } catch (_) {
        _cache.remove(path);
        rethrow;
      }
    });
  }

  static List<List<FlSpot>> parse(String text) {
    final lines = text.trim().split(RegExp(r'\r?\n'));
    final headers = lines.first.replaceAll('\uFEFF', '').split(',');
    final indices = [
      'SD3neg',
      'SD2neg',
      'SD0',
      'SD2',
      'SD3',
    ].map(headers.indexOf).toList();
    if (indices.any((i) => i < 0)) {
      throw const FormatException('Kolom WHO tidak lengkap');
    }
    final curves = List.generate(5, (_) => <FlSpot>[]);
    for (final line in lines.skip(1)) {
      if (line.trim().isEmpty) continue;
      final row = line.split(',');
      final x = double.parse(row.first);
      for (var i = 0; i < 5; i++) {
        final y = double.parse(row[indices[i]]);
        if (!x.isFinite || !y.isFinite) {
          throw const FormatException('Nilai WHO tidak valid');
        }
        curves[i].add(FlSpot(x, y));
      }
    }
    for (final curve in curves) {
      curve.sort((a, b) => a.x.compareTo(b.x));
    }
    return curves;
  }
}

enum ChartRange { zeroToTwentyFourMonths, twentyFourToSixtyMonths }

extension ChartRangeExt on ChartRange {
  String get label => switch (this) {
    ChartRange.zeroToTwentyFourMonths => 'Grafik 0 - 24 Bulan',
    ChartRange.twentyFourToSixtyMonths => 'Grafik 24 - 60 Bulan',
  };
}

class GrowthChartContent extends StatefulWidget {
  final BbSubPageConfig config;
  final String childName;
  final String birthDate;
  final ValueChanged<ChartRange>? onRangeChanged;
  final Color accentColor;

  const GrowthChartContent({
    super.key,
    required this.config,
    required this.childName,
    required this.birthDate,
    this.onRangeChanged,
    required this.accentColor,
  });

  @override
  State<GrowthChartContent> createState() => _GrowthChartContentState();
}

class _GrowthChartContentState extends State<GrowthChartContent> {
  ChartRange _chartRange = ChartRange.zeroToTwentyFourMonths;
  Future<List<List<FlSpot>>>? _standardFuture;
  String? _standardKey;

  List<ChartRange> get _availableRanges => _ageInMonths > 24
      ? const [
          ChartRange.zeroToTwentyFourMonths,
          ChartRange.twentyFourToSixtyMonths,
        ]
      : const [ChartRange.zeroToTwentyFourMonths];

  int get _ageInMonths {
    final birthDate = AppDateFormatter.parseDate(widget.birthDate);
    final now = DateTime.now();
    var months = (now.year - birthDate.year) * 12 + now.month - birthDate.month;
    if (now.day < birthDate.day) months--;
    return months.clamp(0, 60);
  }

  ChartRange get _effectiveRange => widget.config.hasAgeDropdown
      ? _chartRange
      : (_ageInMonths >= 24
            ? ChartRange.twentyFourToSixtyMonths
            : ChartRange.zeroToTwentyFourMonths);

  ChartAxisConfig get _activeConfig => widget.config.hasAgeDropdown
      ? (widget.config.rangeConfigs[_effectiveRange] ??
            widget.config.rangeConfigs.values.first)
      : widget.config.rangeConfigs.values.first;

  String _toAgeRange(ChartRange range) =>
      range == ChartRange.zeroToTwentyFourMonths ? '0-24' : '24-60';
  String get _activeYAxisLabel => widget.config.yAxisLabel;

  void _loadStandards() {
    if (widget.config.gender == null || widget.config.analysisType == null) {
      return;
    }
    final key =
        '${widget.config.analysisType}_${widget.config.gender}_${_effectiveRange.name}';
    if (_standardKey == key) return;
    _standardKey = key;
    _standardFuture = Future.sync(
      () => GrowthStandardRepository.load(
        widget.config.analysisType!,
        widget.config.gender!,
        _effectiveRange == ChartRange.twentyFourToSixtyMonths,
      ),
    );
  }

  void _fetchAnalysis() {
    if (widget.config.childId == null || widget.config.analysisType == null) {
      return;
    }
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      context.read<GrowthAnalysesCubit>().fetch(
        childId: widget.config.childId!,
        analysisType: widget.config.analysisType!,
        ageRange: _toAgeRange(_effectiveRange),
      );
    });
  }

  @override
  void initState() {
    super.initState();
    _loadStandards();
    _fetchAnalysis();
  }

  @override
  void didUpdateWidget(covariant GrowthChartContent oldWidget) {
    super.didUpdateWidget(oldWidget);
    _loadStandards();
    if (oldWidget.config.childId != widget.config.childId ||
        oldWidget.config.analysisType != widget.config.analysisType) {
      _fetchAnalysis();
    }
  }

  @override
  Widget build(BuildContext context) {
    final cfg = _activeConfig;

    return LayoutBuilder(
      builder: (context, constraints) {
        final numXCells = ((cfg.maxX - cfg.minX) / cfg.intervalX) + 1;
        final numYCells = ((cfg.maxY - cfg.minY) / cfg.intervalY) + 1;

        // ── Konstanta layout ──
        final leftReserved = 40.0.w; // lebar area label Y (kiri)
        final rightReserved = 16.0.w; // ruang napas label maxX
        final topReserved = 14.0.h; // ruang napas label maxY
        final bottomReserved = 34.0.h; // tinggi area label X

        // Ukuran setiap sel plot dikunci, sehingga kotak grid pada semua
        // indikator tetap identik walaupun jumlah barisnya berbeda.
        const plotCellSize = 24.0;
        final chartHeight =
            (numYCells * plotCellSize) + topReserved + bottomReserved;
        final cellPxX = plotCellSize;
        final calculatedChartWidth =
            (numXCells * cellPxX) + leftReserved + rightReserved;

        // ── Lebar chart ──
        final chartWidth = calculatedChartWidth > constraints.maxWidth
            ? calculatedChartWidth
            : constraints.maxWidth;

        Widget buildChartWidget(List<FlSpot>? apiSpots, String? errorMsg) {
          if (errorMsg != null) {
            return SizedBox(
              height: chartHeight,
              width: chartWidth,
              child: Center(child: Text(errorMsg)),
            );
          }
          return SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: SizedBox(
              height: chartHeight,
              width: chartWidth,
              child: FutureBuilder<List<List<FlSpot>>>(
                future: _standardFuture,
                builder: (context, snapshot) {
                  if (snapshot.hasError) {
                    return const Center(
                      child: Text('Gagal memuat standar WHO'),
                    );
                  }
                  if (widget.config.gender != null && !snapshot.hasData) {
                    return const Center(child: CircularProgressIndicator());
                  }
                  return LineChart(
                    _mainData(
                      cfg,
                      leftReserved,
                      bottomReserved,
                      topReserved,
                      rightReserved,
                      apiSpots,
                      snapshot.data ?? [],
                    ),
                  );
                },
              ),
            ),
          );
        }

        if (widget.config.analysisType != null &&
            widget.config.childId != null) {
          return BlocBuilder<GrowthAnalysesCubit, GrowthAnalysesState>(
            builder: (context, _) {
              final analysesState = context
                  .read<GrowthAnalysesCubit>()
                  .stateFor(
                    widget.config.childId!,
                    widget.config.analysisType!,
                    _toAgeRange(_effectiveRange),
                  );
              if (analysesState is GrowthAnalysesInitial) {
                // Entry kembali Initial (mis. setelah invalidateCache) —
                // ambil ulang data agar chart tidak tertahan spinner.
                WidgetsBinding.instance.addPostFrameCallback((_) {
                  if (!mounted) return;
                  final cubit = context.read<GrowthAnalysesCubit>();
                  if (cubit.stateFor(
                        widget.config.childId!,
                        widget.config.analysisType!,
                        _toAgeRange(_effectiveRange),
                      )
                      is GrowthAnalysesInitial) {
                    cubit.fetch(
                      childId: widget.config.childId!,
                      analysisType: widget.config.analysisType!,
                      ageRange: _toAgeRange(_effectiveRange),
                    );
                  }
                });
                return const Center(
                  child: CircularProgressIndicator(color: Color(0xFF00A735)),
                );
              }
              List<FlSpot>? apiSpots;
              String? errorMsg;
              if (analysesState is GrowthAnalysesLoaded) {
                apiSpots = analysesState.data.dataPoints
                    .map((p) => FlSpot(p.x, p.y))
                    .toList();
              } else if (analysesState is GrowthAnalysesError) {
                errorMsg = analysesState.message;
              }
              final chartWidget = buildChartWidget(apiSpots, errorMsg);
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              widget.config.graficLabel,
                              style: TextStyle(
                                fontFamily: 'PlusJakartaSans',
                                fontWeight: FontWeight.w500,
                                fontSize: 13.sp,
                                color: Colors.black87,
                              ),
                            ),
                            Text(
                              _activeYAxisLabel,
                              style: TextStyle(
                                fontFamily: 'PlusJakartaSans',
                                fontWeight: FontWeight.w500,
                                fontSize: 10.sp,
                                color: Colors.black45,
                              ),
                            ),
                          ],
                        ),
                      ),
                      if (widget.config.hasAgeDropdown) _rangeDropdown(),
                    ],
                  ),
                  SizedBox(height: 12.h),
                  chartWidget,
                  SizedBox(height: 8.h),
                  _chartLegend(cfg.xAxisLabel),
                ],
              );
            },
          );
        }

        final chartWidget = buildChartWidget(null, null);

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        widget.config.graficLabel,
                        style: TextStyle(
                          fontFamily: 'PlusJakartaSans',
                          fontWeight: FontWeight.w500,
                          fontSize: 13.sp,
                          color: Colors.black87,
                        ),
                      ),
                      Text(
                        _activeYAxisLabel,
                        style: TextStyle(
                          fontFamily: 'PlusJakartaSans',
                          fontWeight: FontWeight.w500,
                          fontSize: 10.sp,
                          color: Colors.black45,
                        ),
                      ),
                    ],
                  ),
                ),
                if (widget.config.hasAgeDropdown) _rangeDropdown(),
              ],
            ),
            SizedBox(height: 12.h),
            chartWidget,
            SizedBox(height: 8.h),
            _chartLegend(cfg.xAxisLabel),
          ],
        );
      },
    );
  }

  // ─── Range Dropdown ────────────────────────────────────────────────────────

  Widget _rangeDropdown() {
    return GestureDetector(
      onTap: _showRangePicker,
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 4.h),
        decoration: BoxDecoration(
          color: const Color(0xFFF5F5F5),
          borderRadius: BorderRadius.circular(8.r),
          border: Border.all(color: const Color(0xFFE0E0E0)),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              _chartRange.label,
              style: TextStyle(
                fontFamily: 'PlusJakartaSans',
                fontWeight: FontWeight.w500,
                fontSize: 11.sp,
                color: Colors.black54,
              ),
            ),
            SizedBox(width: 4.w),
            Icon(Icons.keyboard_arrow_down, size: 14.sp, color: Colors.black54),
          ],
        ),
      ),
    );
  }

  void _showRangePicker() {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20.r)),
      ),
      builder: (bottomSheetContext) {
        return Padding(
          padding: EdgeInsets.fromLTRB(20.w, 12.h, 20.w, 24.h),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Container(
                  width: 40.w,
                  height: 4.h,
                  margin: EdgeInsets.only(bottom: 24.h),
                  decoration: BoxDecoration(
                    color: Colors.grey[300],
                    borderRadius: BorderRadius.circular(2.r),
                  ),
                ),
              ),
              Text(
                'Tampilan Grafik',
                style: TextStyle(
                  fontFamily: 'PlusJakartaSans',
                  fontWeight: FontWeight.w600,
                  fontSize: 16.sp,
                  color: Colors.black87,
                ),
              ),
              SizedBox(height: 16.h),
              ..._availableRanges.map((range) {
                return Column(
                  children: [
                    ListTile(
                      contentPadding: EdgeInsets.zero,
                      title: Text(
                        range.label,
                        style: TextStyle(
                          fontFamily: 'PlusJakartaSans',
                          fontWeight: FontWeight.w500,
                          fontSize: 14.sp,
                          color: Colors.black87,
                        ),
                      ),
                      onTap: () {
                        setState(() {
                          _chartRange = range;
                          _loadStandards();
                        });
                        widget.onRangeChanged?.call(range);
                        if (widget.config.analysisType != null &&
                            widget.config.childId != null) {
                          context.read<GrowthAnalysesCubit>().fetch(
                            childId: widget.config.childId!,
                            analysisType: widget.config.analysisType!,
                            ageRange: _toAgeRange(range),
                          );
                        }
                        Navigator.of(bottomSheetContext).pop();
                      },
                    ),
                    if (range != _availableRanges.last)
                      const Divider(
                        height: 1,
                        thickness: 1,
                        color: Color(0xFFF0F0F0),
                      ),
                  ],
                );
              }),
            ],
          ),
        );
      },
    );
  }

  Widget _chartLegend(String xLabel) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          children: [
            Container(width: 22.w, height: 3.h, color: const Color(0xFF2463A0)),
            SizedBox(width: 6.w),
            Text(
              'Pertumbuhan ${widget.childName.split(' ').last}',
              style: TextStyle(
                fontFamily: 'PlusJakartaSans',
                fontWeight: FontWeight.w500,
                fontSize: 11.sp,
                color: Colors.black54,
              ),
            ),
          ],
        ),
        Text(
          xLabel,
          style: TextStyle(
            fontFamily: 'PlusJakartaSans',
            fontWeight: FontWeight.w500,
            fontSize: 11.sp,
            color: Colors.black45,
          ),
        ),
      ],
    );
  }

  // ─── Chart Data (mengikuti pola resmi fl_chart: lihat line_chart_sample2) ──

  List<FlSpot> _getSpots(ChartAxisConfig cfg, List<FlSpot>? apiSpots) {
    final points = (apiSpots ?? <FlSpot>[])
        .where(
          (p) =>
              p.x.isFinite &&
              p.y.isFinite &&
              p.x >= cfg.minX &&
              p.x <= cfg.maxX,
        )
        .toList();
    points.sort((a, b) => a.x.compareTo(b.x));
    return points;
  }

  Widget _leftTitleWidgets(double value, TitleMeta meta, ChartAxisConfig cfg) {
    return SideTitleWidget(
      meta: meta,
      child: Text(
        value.toInt().toString(),
        style: TextStyle(fontSize: 11.sp, color: Colors.black54),
      ),
    );
  }

  Widget _bottomTitleWidgets(
    double value,
    TitleMeta meta,
    ChartAxisConfig cfg,
  ) {
    if (value < cfg.minX || value > cfg.maxX) return const SizedBox.shrink();
    return SideTitleWidget(
      meta: meta,
      child: Text(
        cfg.isMonths ? value.toInt().toString() : value.toStringAsFixed(0),
        style: TextStyle(fontSize: 11.sp, color: Colors.black54),
      ),
    );
  }

  LineChartData _mainData(
    ChartAxisConfig cfg,
    double leftReserved,
    double bottomReserved,
    double topReserved,
    double rightReserved,
    List<FlSpot>? apiSpots,
    List<List<FlSpot>> references,
  ) {
    final curves = references.map((points) => _getSpots(cfg, points)).toList();
    final child = _getSpots(cfg, apiSpots ?? []);
    final values = [...curves.expand((c) => c), ...child].map((p) => p.y);
    var minY = cfg.minY;
    var maxY = cfg.maxY;
    for (final value in values) {
      if (value < minY) minY = (value / cfg.intervalY).floor() * cfg.intervalY;
      if (value > maxY) maxY = (value / cfg.intervalY).ceil() * cfg.intervalY;
    }
    const colors = [
      Color(0xFF555555),
      Color(0xFFC66C87),
      Color(0xFF459985),
      Color(0xFFC66C87),
      Color(0xFF555555),
    ];
    final minorY = cfg.intervalY / 5;
    final minorX = cfg.intervalX / 2;
    bool major(double value, double interval) =>
        (value / interval - (value / interval).round()).abs() < 0.00001;
    return LineChartData(
      backgroundColor: Colors.white,
      clipData: const FlClipData.all(),
      minX: cfg.minX,
      maxX: cfg.maxX,
      minY: minY,
      maxY: maxY,
      gridData: FlGridData(
        show: true,
        drawHorizontalLine: true,
        drawVerticalLine: true,
        horizontalInterval: minorY,
        verticalInterval: minorX,
        getDrawingHorizontalLine: (v) => FlLine(
          color: major(v, cfg.intervalY)
              ? const Color(0xFFD5DADD)
              : const Color(0xFFF0F2F3),
          strokeWidth: major(v, cfg.intervalY) ? 0.8 : 0.5,
        ),
        getDrawingVerticalLine: (v) => FlLine(
          color: major(v, cfg.intervalX)
              ? const Color(0xFFD5DADD)
              : const Color(0xFFF0F2F3),
          strokeWidth: major(v, cfg.intervalX) ? 0.8 : 0.5,
        ),
      ),
      borderData: FlBorderData(
        show: true,
        border: Border.all(color: const Color(0xFFD0D6D9), width: 0.8),
      ),
      titlesData: FlTitlesData(
        leftTitles: AxisTitles(
          sideTitles: SideTitles(
            showTitles: true,
            reservedSize: leftReserved,
            interval: cfg.intervalY,
            getTitlesWidget: (value, meta) =>
                _leftTitleWidgets(value, meta, cfg),
          ),
        ),
        bottomTitles: AxisTitles(
          sideTitles: SideTitles(
            showTitles: true,
            reservedSize: bottomReserved,
            interval: cfg.intervalX,
            getTitlesWidget: (value, meta) =>
                _bottomTitleWidgets(value, meta, cfg),
          ),
        ),
        topTitles: AxisTitles(
          sideTitles: SideTitles(
            showTitles: true,
            reservedSize: topReserved,
            getTitlesWidget: (_, __) => const SizedBox.shrink(),
          ),
        ),
        rightTitles: AxisTitles(
          sideTitles: SideTitles(
            showTitles: true,
            reservedSize: rightReserved,
            getTitlesWidget: (_, __) => const SizedBox.shrink(),
          ),
        ),
      ),
      // Semua garis memakai polyline tegas antar titik data. Interpolasi kurva
      // sengaja dimatikan karena dapat menghasilkan gelombang kecil/keriting
      // pada data standar maupun garis pengukuran anak.
      lineBarsData: [
        for (var i = 0; i < curves.length; i++)
          LineChartBarData(
            spots: curves[i],
            isCurved: false,
            color: colors[i].withValues(alpha: 0.48),
            barWidth: 1.5,
            dotData: const FlDotData(show: false),
          ),
        LineChartBarData(
          spots: child,
          color: const Color(0xFF2463A0),
          barWidth: 2.8,
          isCurved: false,
          dotData: const FlDotData(show: false),
        ),
      ],
      lineTouchData: LineTouchData(
        handleBuiltInTouches: true,
        touchTooltipData: LineTouchTooltipData(
          getTooltipColor: (_) => const Color(0xFFF7FAFC),
          tooltipRoundedRadius: 8,
          tooltipPadding: const EdgeInsets.symmetric(
            horizontal: 10,
            vertical: 7,
          ),
          fitInsideHorizontally: true,
          fitInsideVertically: true,
          getTooltipItems: (spots) => spots.map((spot) {
            final isChild = spot.barIndex == curves.length;
            const standardLabels = [
              'STD -3',
              'STD -2',
              'STD 0',
              'STD +2',
              'STD +3',
            ];
            final label = isChild
                ? widget.childName
                : standardLabels[spot.barIndex.clamp(
                    0,
                    standardLabels.length - 1,
                  )];
            return LineTooltipItem(
              '$label\n${spot.y.toStringAsFixed(1)}',
              TextStyle(
                color: isChild
                    ? const Color(0xFF2463A0)
                    : const Color(0xFF53616A),
                fontSize: 10.sp,
                fontWeight: FontWeight.w600,
              ),
            );
          }).toList(),
        ),
        getTouchedSpotIndicator: (barData, spotIndexes) => spotIndexes.map((_) {
          return TouchedSpotIndicatorData(
            FlLine(color: const Color(0xFFB7C5CC), strokeWidth: 1),
            FlDotData(
              show: true,
              getDotPainter: (spot, percent, bar, index) => FlDotCirclePainter(
                radius: 4,
                color: bar.color ?? const Color(0xFF2463A0),
                strokeColor: Colors.white,
                strokeWidth: 2,
              ),
            ),
          );
        }).toList(),
      ),
    );
  }
}
