import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nusagizi/core/widgets/app_card.dart';
import 'package:nusagizi/features/mother/growth/presentation/widgets/chart_info_bottom_sheet.dart';

class ChartCardTitle extends StatelessWidget {
  final String title;
  final String subtitle;
  final ChartInfoContent infoContent;

  const ChartCardTitle({
    super.key,
    required this.title,
    required this.subtitle,
    required this.infoContent,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Flexible(
              child: Text(
                title,
                style: TextStyle(
                  fontFamily: 'PlusJakartaSans',
                  fontWeight: FontWeight.w600,
                  fontSize: 13.sp,
                  color: Colors.black87,
                ),
                textAlign: TextAlign.center,
              ),
            ),
            SizedBox(width: 4.w),
            GestureDetector(
              onTap: () => showModalBottomSheet(
                context: context,
                isScrollControlled: true,
                backgroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.vertical(
                    top: Radius.circular(24.r),
                  ),
                ),
                builder: (context) =>
                    ChartInfoBottomSheet(content: infoContent),
              ),
              child: Icon(
                Icons.error_outline_rounded,
                size: 16.sp,
                color: Colors.black38,
              ),
            ),
          ],
        ),
        SizedBox(height: 2.h),
        Text(
          subtitle,
          style: TextStyle(
            fontFamily: 'PlusJakartaSans',
            fontWeight: FontWeight.w400,
            fontSize: 11.sp,
            color: Colors.black45,
          ),
          textAlign: TextAlign.center,
        ),
      ],
    );
  }
}

class ChartCardShell extends StatelessWidget {
  final Widget header;
  final double? chartHeight;
  final Widget chart;

  const ChartCardShell({
    super.key,
    required this.header,
    this.chartHeight,
    required this.chart,
  });

  @override
  Widget build(BuildContext context) {
    // Shell mengikuti tinggi konten; kartu yang butuh bounded child (PageView)
    // harus membungkusnya sendiri dengan SizedBox.
    return AppCard(
      padding: EdgeInsets.zero,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          header,
          SizedBox(height: 12.h),
          const Divider(height: 1, thickness: 1, color: Color(0xFFF0F0F0)),
          chart,
        ],
      ),
    );
  }
}
