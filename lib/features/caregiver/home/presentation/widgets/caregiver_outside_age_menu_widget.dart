import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:nusagizi/core/config/assets/app_vectors.dart';
import 'package:nusagizi/features/mother/home/domain/entities/child_header_entity.dart';
import 'package:nusagizi/features/caregiver/home/domain/entities/caregiver_today_menu_entity.dart';

class CaregiverOutsideAgeMenuWidget extends StatelessWidget {
  final ChildHeaderEntity child;
  final CaregiverTodayMenuEntity data;
  const CaregiverOutsideAgeMenuWidget({
    super.key,
    required this.child,
    required this.data,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Menu Hari Ini',
              style: TextStyle(
                fontFamily: 'PlusJakartaSans',
                fontSize: 18.sp,
                fontWeight: FontWeight.w600,
                color: const Color(0xFF202020),
              ),
            ),
            _buildStatusBadge(
              label: 'Tidak tersedia',
              foreground: const Color(0xFF6A6A6A),
              background: const Color(0x33D2D2D2),
            ),
          ],
        ),
        SizedBox(height: 16.h),

        Container(
          width: double.infinity,
          padding: EdgeInsets.all(24.w),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16.r),
            boxShadow: const [
              BoxShadow(color: Color(0x0D000000), blurRadius: 10),
            ],
          ),
          child: Column(
            children: [
              SvgPicture.asset(
                AppVectors.childAgeOutofrange,
                height: 160.h,
                width: 280.w,
              ),
              SizedBox(height: 13.h),
              Text(
                'Menu tidak tersedia untuk usia ini',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontFamily: 'PlusJakartaSans',
                  fontSize: 18.sp,
                  fontWeight: FontWeight.w600,
                  color: const Color(0xFF202020),
                ),
              ),
              SizedBox(height: 4.h),
              Text(
                data.message ??
                    'Menu otomatis hanya dapat dibuat untuk anak berusia mulai 6 bulan sampai sebelum 60 bulan.',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontFamily: 'PlusJakartaSans',
                  fontSize: 12.sp,
                  color: const Color(0xFF6A6A6A),
                  height: 1.5,
                ),
              ),
              SizedBox(height: 32.h),
              Container(
                width: double.infinity,
                padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 12.h),
                decoration: BoxDecoration(
                  color: const Color(0xFFF4F4F4),
                  border: Border.all(color: const Color(0xFF6A6A6A), width: .5),
                  borderRadius: BorderRadius.circular(16.r),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        const Icon(
                          Icons.info_outline_rounded,
                          size: 16,
                          color: Color(0xFF6A6A6A),
                        ),
                        SizedBox(width: 12.w),
                        Text(
                          'Kenapa ada batas usia?',
                          style: TextStyle(
                            fontFamily: 'PlusJakartaSans',
                            fontSize: 12.sp,
                            fontWeight: FontWeight.w600,
                            color: const Color(0xFF6A6A6A),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 4.h),
                    Text(
                      'Perhitungan porsi dan kebutuhan gizi pada fitur ini dirancang khusus untuk masa MPASI hingga anak berusia kurang dari 5 tahun.',
                      style: TextStyle(
                        fontFamily: 'PlusJakartaSans',
                        fontSize: 10.sp,
                        color: const Color(0xFF6A6A6A),
                        height: 1.5,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildStatusBadge({
    required String label,
    required Color foreground,
    required Color background,
  }) {
    return Container(
      height: 26.h,
      padding: EdgeInsets.symmetric(horizontal: 8.w),
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(100.r),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 6.w,
            height: 6.w,
            decoration: BoxDecoration(
              color: foreground,
              shape: BoxShape.circle,
            ),
          ),
          SizedBox(width: 6.w),
          Text(
            label,
            style: TextStyle(
              fontFamily: 'PlusJakartaSans',
              fontSize: 12.sp,
              fontWeight: FontWeight.w500,
              color: foreground,
            ),
          ),
        ],
      ),
    );
  }
}
