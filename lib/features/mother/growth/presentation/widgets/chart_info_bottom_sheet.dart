import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ChartInfoContent {
  final String title;
  final List<String> paragraphs;
  final List<String> boldTexts;
  final List<ChartCategory> categories;
  final String? calloutTitle;
  final List<String> calloutLines;
  final List<String> calloutBoldTexts;
  final List<String> insightBoldTexts;
  final Color? insightBackgroundColor;
  final Color? insightTextColor;

  const ChartInfoContent({
    required this.title,
    required this.paragraphs,
    this.boldTexts = const [],
    this.categories = const [],
    this.calloutTitle,
    this.calloutLines = const [],
    this.calloutBoldTexts = const [],
    this.insightBoldTexts = const [],
    this.insightBackgroundColor,
    this.insightTextColor,
  });
}

class ChartCategory {
  final String label;
  final String range;
  final Color color;
  final Color? backgroundColor;

  const ChartCategory(
    this.label,
    this.range,
    this.color, {
    this.backgroundColor,
  });
}

class ChartInfoBottomSheet extends StatelessWidget {
  final ChartInfoContent content;

  const ChartInfoBottomSheet({super.key, required this.content});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      top: false,
      child: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.fromLTRB(21.w, 17.h, 21.w, 34.h),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Container(
                  width: 43.w,
                  height: 4.h,
                  margin: EdgeInsets.only(bottom: 17.h),
                  decoration: BoxDecoration(
                    color: const Color(0xFFE5E7EB),
                    borderRadius: BorderRadius.circular(99.r),
                  ),
                ),
              ),
              Text(
                content.title,
                style: TextStyle(
                  fontFamily: 'PlusJakartaSans',
                  fontWeight: FontWeight.w700,
                  fontSize: 17.sp,
                  height: 1.5,
                  color: const Color(0xFF101828),
                ),
              ),
              SizedBox(height: 13.h),
              ...content.paragraphs.map(
                (paragraph) => Padding(
                  padding: EdgeInsets.only(bottom: 12.h),
                  child: _buildInfoText(
                    text: paragraph,
                    boldTexts: content.boldTexts,
                    fontSize: 15.sp,
                    color: const Color(0xFF202020),
                  ),
                ),
              ),
              if (content.categories.isNotEmpty ||
                  content.calloutLines.isNotEmpty)
                Container(
                  width: double.infinity,
                  padding: EdgeInsets.all(13.w),
                  decoration: BoxDecoration(
                    color: const Color(0xFFF9FAFB),
                    borderRadius: BorderRadius.circular(13.r),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      if (content.calloutTitle != null) ...[
                        Text(
                          content.calloutTitle!,
                          style: TextStyle(
                            fontFamily: 'PlusJakartaSans',
                            fontWeight: FontWeight.w600,
                            fontSize: 15.sp,
                            color: const Color(0xFF202020),
                          ),
                        ),
                        SizedBox(height: 8.h),
                      ],
                      ...content.calloutLines.map(
                        (line) => Padding(
                          padding: EdgeInsets.only(bottom: 4.h),
                          child: _buildInfoText(
                            text: line,
                            boldTexts: content.calloutBoldTexts,
                            fontSize: 13.sp,
                            color: const Color(0xFF202020),
                          ),
                        ),
                      ),
                      ...content.categories.indexed.map(
                        (entry) => _buildCategoryRow(
                          category: entry.$2,
                          addTopPadding: entry.$1 > 0,
                        ),
                      ),
                    ],
                  ),
                ),
              SizedBox(height: 21.h),
              SizedBox(
                width: double.infinity,
                height: 48.h,
                child: ElevatedButton(
                  onPressed: () => Navigator.pop(context),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF00A735),
                    foregroundColor: const Color(0xFFFFFFFA),
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8.r),
                    ),
                  ),
                  child: Text(
                    'Mengerti',
                    style: TextStyle(
                      fontFamily: 'PlusJakartaSans',
                      fontWeight: FontWeight.w500,
                      fontSize: 14.sp,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildCategoryRow({
    required ChartCategory category,
    required bool addTopPadding,
  }) {
    final usesBackground = category.backgroundColor != null;

    return Container(
      margin: EdgeInsets.only(top: addTopPadding ? 8.h : 0),
      padding: usesBackground
          ? EdgeInsets.symmetric(horizontal: 13.w, vertical: 8.5.h)
          : EdgeInsets.zero,
      decoration: usesBackground
          ? BoxDecoration(
              color: category.backgroundColor,
              borderRadius: BorderRadius.circular(9.r),
            )
          : null,
      child: Row(
        children: [
          Expanded(
            child: Text(
              usesBackground ? category.range : category.label,
              style: TextStyle(
                fontFamily: 'PlusJakartaSans',
                fontWeight: usesBackground ? FontWeight.w400 : FontWeight.w600,
                fontSize: usesBackground ? 12.9.sp : 13.sp,
                height: 1.5,
                color: usesBackground
                    ? const Color(0xFF4A5565)
                    : category.color,
              ),
            ),
          ),
          SizedBox(width: 12.w),
          Text(
            usesBackground ? category.label : category.range,
            style: TextStyle(
              fontFamily: 'PlusJakartaSans',
              fontWeight: usesBackground ? FontWeight.w600 : FontWeight.w400,
              fontSize: usesBackground ? 15.sp : 13.sp,
              height: 1.5,
              color: usesBackground ? category.color : const Color(0xFF6A7282),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInfoText({
    required String text,
    required List<String> boldTexts,
    required double fontSize,
    required Color color,
  }) {
    final baseStyle = TextStyle(
      fontFamily: 'PlusJakartaSans',
      fontWeight: FontWeight.w400,
      fontSize: fontSize,
      height: 1.5,
      color: color,
    );

    if (boldTexts.isEmpty) return Text(text, style: baseStyle);

    final escaped = boldTexts.map(RegExp.escape).join('|');
    final matches = RegExp(escaped).allMatches(text).toList();
    final spans = <TextSpan>[];
    var cursor = 0;

    for (final match in matches) {
      if (match.start > cursor) {
        spans.add(TextSpan(text: text.substring(cursor, match.start)));
      }
      spans.add(
        TextSpan(
          text: match.group(0),
          style: const TextStyle(fontWeight: FontWeight.w700),
        ),
      );
      cursor = match.end;
    }

    if (cursor < text.length) {
      spans.add(TextSpan(text: text.substring(cursor)));
    }

    return Text.rich(TextSpan(style: baseStyle, children: spans));
  }
}
