import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:nusagizi/core/config/assets/app_vectors.dart';
import 'package:nusagizi/features/mother/home/domain/entities/child_header_entity.dart';
import 'package:nusagizi/features/caregiver/home/domain/entities/caregiver_today_menu_entity.dart';

class CaregiverBlockedMenuWidget extends StatelessWidget {
  final ChildHeaderEntity child;
  final CaregiverTodayMenuEntity data;

  const CaregiverBlockedMenuWidget({
    super.key,
    required this.child,
    required this.data,
  });

  @override
  Widget build(BuildContext context) {
    final urgent = data.menuStatus == 'refer_urgent';
    final accent = urgent ? const Color(0xFFDA2B1E) : const Color(0xFFF97316);
    final background = urgent
        ? const Color(0xFFFFE6ED)
        : const Color(0x1AF97316);
    final title = urgent
        ? 'Menu belum bisa dibuat'
        : 'Menu belum tersedia hari ini';
    final message = data.message?.isNotEmpty == true
        ? data.message!
        : urgent
        ? 'Karena status gizi ${child.name} perlu penanganan khusus, menu baru dapat dibuat setelah pemeriksaan dokter.'
        : 'Kami perlu catatan atau rujukan dokter agar menu ${child.name} aman dan sesuai kebutuhannya.';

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
              label: urgent
                  ? 'Perlu pemeriksaan lebih lanjut'
                  : 'Perlu dilengkapi',
              foreground: accent,
              background: background,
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
                urgent
                    ? AppVectors.childReferUrgent
                    : AppVectors.childNeedNotes,
                height: 160.h,
                width: 280.w,
              ),
              SizedBox(height: 14.h),
              Text(
                title,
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
                message,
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
                  color: background,
                  border: Border.all(color: accent, width: .5),
                  borderRadius: BorderRadius.circular(16.r),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Icon(
                          urgent ? Icons.warning_rounded : Icons.close_rounded,
                          size: 16.sp,
                          color: accent,
                        ),
                        SizedBox(width: 12.w),
                        Expanded(
                          child: Text(
                            urgent
                                ? 'Konsultasi dokter diperlukan'
                                : 'Catatan konsultasi belum ada',
                            style: TextStyle(
                              fontFamily: 'PlusJakartaSans',
                              fontSize: 12.sp,
                              fontWeight: FontWeight.w600,
                              color: accent,
                            ),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 4.h),
                    Text(
                      urgent
                          ? 'Temui dokter dan minta dokter mengisi Catatan Konsultasi ${child.name} agar menu dapat disusun dengan aman.'
                          : 'Lengkapi informasi kondisi kesehatan terlebih dahulu.',
                      style: TextStyle(
                        fontFamily: 'PlusJakartaSans',
                        fontSize: 10.sp,
                        color: accent,
                        height: 1.5,
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 16.h),
              Text(
                'Menu akan dibuat setelah catatan ditinjau oleh tim ahli gizi.',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontFamily: 'PlusJakartaSans',
                  fontSize: 12.sp,
                  color: const Color(0xFF6A6A6A),
                  height: 1.5,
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
