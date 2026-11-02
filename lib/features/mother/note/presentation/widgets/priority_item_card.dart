import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
class PriorityItemCard extends StatelessWidget {
  final String name;
  final int frequency;
  final VoidCallback onIncrement;
  final VoidCallback onDecrement;
  final VoidCallback onDelete;
  const PriorityItemCard({
    super.key,
    required this.name,
    required this.frequency,
    required this.onIncrement,
    required this.onDecrement,
    required this.onDelete,
  });
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 12.h),
      decoration: BoxDecoration(
        color: const Color(0xFFFAFAFA),
        borderRadius: BorderRadius.circular(8.r),
        border: Border.all(color: const Color(0xFFD2D2D2).withValues(alpha: 0.5)),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  style: TextStyle(
                    fontFamily: 'PlusJakartaSans',
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w600,
                    color: const Color(0xFF202020),
                  ),
                ),
                SizedBox(height: 2.h),
                Text(
                  'Maksimal dikonsumsi',
                  style: TextStyle(
                    fontFamily: 'PlusJakartaSans',
                    fontSize: 11.sp,
                    fontWeight: FontWeight.w400,
                    color: const Color(0xFF909090),
                  ),
                ),
              ],
            ),
          ),
          Container(
            height: 32.h,
            decoration: BoxDecoration(
              color: const Color(0xFFFFFFFA),
              borderRadius: BorderRadius.circular(6.r),
              border: Border.all(
                color: const Color(0xFFD2D2D2).withValues(alpha: 0.3),
              ),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                InkWell(
                  onTap: onDecrement,
                  child: Container(
                    width: 28.w,
                    height: 32.h,
                    alignment: Alignment.center,
                    child: Icon(
                      Icons.remove,
                      size: 14.sp,
                      color: const Color(0xFF6A6A6A),
                    ),
                  ),
                ),
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 8.w),
                  child: Text(
                    frequency.toString(),
                    style: TextStyle(
                      fontFamily: 'PlusJakartaSans',
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w700,
                      color: const Color(0xFF202020),
                    ),
                  ),
                ),
                InkWell(
                  onTap: onIncrement,
                  child: Container(
                    width: 28.w,
                    height: 32.h,
                    decoration: BoxDecoration(
                      color: const Color(0xFF00A735),
                      borderRadius: BorderRadius.horizontal(
                        right: Radius.circular(6.r),
                      ),
                    ),
                    alignment: Alignment.center,
                    child: Icon(
                      Icons.add,
                      size: 14.sp,
                      color: Colors.white,
                    ),
                  ),
                ),
              ],
            ),
          ),
          SizedBox(width: 4.w),
          Text(
            'kali / minggu',
            style: TextStyle(
              fontFamily: 'PlusJakartaSans',
              fontSize: 11.sp,
              fontWeight: FontWeight.w400,
              color: const Color(0xFF909090),
            ),
          ),
          SizedBox(width: 8.w),
          InkWell(
            onTap: onDelete,
            child: Icon(
              Icons.delete_outline,
              size: 20.sp,
              color: const Color(0xFFDA2B1E),
            ),
          ),
        ],
      ),
    );
  }
}
