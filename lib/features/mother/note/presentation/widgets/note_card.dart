import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:nusagizi/router.dart';

class NoteCard extends StatelessWidget {
  final String id;
  final String childName;
  final DateTime periodStart;
  final DateTime periodEnd;
  final String evaluationTarget;
  final int prohibitionCount;
  final int spiceCount;
  final int cookingMethodCount;

  const NoteCard({
    super.key,
    required this.id,
    required this.childName,
    required this.periodStart,
    required this.periodEnd,
    required this.evaluationTarget,
    required this.prohibitionCount,
    required this.spiceCount,
    required this.cookingMethodCount,
  });

  String _formatDate(DateTime date) {
    return DateFormat('d MMM yyyy', 'id_ID').format(date);
  }

  bool get isExpired {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    return today.isAfter(periodEnd);
  }

  int get totalPantangan => prohibitionCount + spiceCount + cookingMethodCount;

  @override
  Widget build(BuildContext context) {
    final formattedPeriod =
        '${_formatDate(periodStart)} - ${_formatDate(periodEnd)}';

    return GestureDetector(
      onTap: () => context.pushNamed(
        AppRoutes.noteDetail.name,
        pathParameters: {'id': id},
      ),
      child: Container(
        padding: EdgeInsets.all(20.w),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16.r),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.02),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Text(
                    childName,
                    style: TextStyle(
                      fontFamily: 'PlusJakartaSans',
                      color: const Color(0xFF202020),
                      fontSize: 16.sp,
                      fontWeight: FontWeight.w600,
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                SizedBox(width: 12.w),
                Row(
                  children: [
                    Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: 8.w,
                        vertical: 4.h,
                      ),
                      decoration: BoxDecoration(
                        color: isExpired
                            ? const Color(0xFFF5F5F5)
                            : const Color(0xFFE8F5E9),
                        borderRadius: BorderRadius.circular(12.r),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Container(
                            width: 6.w,
                            height: 6.w,
                            decoration: BoxDecoration(
                              color: isExpired
                                  ? const Color(0xFF909090)
                                  : const Color(0xFF00A735),
                              shape: BoxShape.circle,
                            ),
                          ),
                          SizedBox(width: 4.w),
                          Text(
                            isExpired ? 'Kadaluwarsa' : 'Aktif',
                            style: TextStyle(
                              fontFamily: 'PlusJakartaSans',
                              color: isExpired
                                  ? const Color(0xFF909090)
                                  : const Color(0xFF00A735),
                              fontSize: 12.sp,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(width: 4.w),
                    Icon(
                      Icons.chevron_right,
                      color: const Color(0xFF909090),
                      size: 20.sp,
                    ),
                  ],
                ),
              ],
            ),
            SizedBox(height: 6.h),

            Row(
              children: [
                Icon(
                  Icons.access_time_filled,
                  color: const Color(0xFF909090),
                  size: 14.sp,
                ),
                SizedBox(width: 6.w),
                Text(
                  formattedPeriod,
                  style: TextStyle(
                    fontFamily: 'PlusJakartaSans',
                    color: const Color(0xFF909090),
                    fontSize: 12.sp,
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ],
            ),
            SizedBox(height: 12.h),

            if (evaluationTarget.isNotEmpty) ...[
              RichText(
                text: TextSpan(
                  children: [
                    TextSpan(
                      text: 'Target saat evaluasi:\n',
                      style: TextStyle(
                        fontFamily: 'PlusJakartaSans',
                        color: isExpired
                            ? const Color(0xFF202020)
                            : const Color(0xFF00A735),
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w600,
                        height: 1.5,
                      ),
                    ),
                    TextSpan(
                      text: evaluationTarget,
                      style: TextStyle(
                        fontFamily: 'PlusJakartaSans',
                        color: const Color(0xFF909090),
                        fontSize: 12.sp,
                        fontWeight: FontWeight.w400,
                        height: 1.5,
                      ),
                    ),
                  ],
                ),
                maxLines: 3,
                overflow: TextOverflow.ellipsis,
              ),
              SizedBox(height: 12.h),
            ],

            if (totalPantangan > 0)
              Container(
                padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
                decoration: BoxDecoration(
                  color: const Color(0xFFFFE6ED),
                  borderRadius: BorderRadius.circular(12.r),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      width: 6.w,
                      height: 6.w,
                      decoration: const BoxDecoration(
                        color: Color(0xFFDA2B1E),
                        shape: BoxShape.circle,
                      ),
                    ),
                    SizedBox(width: 4.w),
                    Text(
                      '$totalPantangan pantangan',
                      style: TextStyle(
                        fontFamily: 'PlusJakartaSans',
                        color: const Color(0xFFDA2B1E),
                        fontSize: 12.sp,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }
}
