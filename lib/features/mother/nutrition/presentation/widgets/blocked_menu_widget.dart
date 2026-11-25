import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:nusagizi/core/config/assets/app_vectors.dart';
import 'package:nusagizi/core/utils/number_extension.dart';
import 'package:nusagizi/core/widgets/headers/header_primary_features.dart';
import 'package:nusagizi/features/mother/home/domain/entities/child_header_entity.dart';
import 'package:nusagizi/features/mother/nutrition/domain/entities/nutrition_today_entity.dart';
import 'package:nusagizi/router.dart';

class BlockedMenuWidget extends StatelessWidget {
  final ChildHeaderEntity child;
  final NutritionTodayEntity data;
  final VoidCallback onPickerTapped;
  final List<Widget> actions;

  const BlockedMenuWidget({
    super.key,
    required this.child,
    required this.data,
    required this.onPickerTapped,
    required this.actions,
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

    return Scaffold(
      backgroundColor: const Color(0xFFFFFAFA),
      appBar: HeaderPrimaryFeatures(
        profile: child,
        accentColor: const Color(0xFF00A735),
        onPickerTapped: onPickerTapped,
        actions: actions,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.fromLTRB(16.w, 16.h, 16.w, 24.h),
          child: Column(
            children: [
              _summary(),
              SizedBox(height: 24.h),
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
                  _badge(
                    urgent
                        ? 'Perlu pemeriksaan lebih lanjut'
                        : 'Perlu dilengkapi',
                    background,
                    accent,
                  ),
                ],
              ),
              SizedBox(height: 20.h),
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
                    _alert(urgent, accent, background),
                    SizedBox(height: 16.h),
                    SizedBox(
                      width: double.infinity,
                      height: 48.h,
                      child: ElevatedButton(
                        onPressed: () =>
                            context.goNamed(AppRoutes.noteMother.name),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF00A735),
                          elevation: 0,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8.r),
                          ),
                        ),
                        child: Text(
                          urgent
                              ? 'Perbarui catatan konsultasi'
                              : 'Buka catatan konsultasi',
                          style: TextStyle(
                            fontFamily: 'PlusJakartaSans',
                            color: Colors.white,
                            fontSize: 14.sp,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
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
      ),
    );
  }

  Widget _summary() => Container(
    padding: EdgeInsets.all(20.w),
    decoration: BoxDecoration(
      color: const Color(0xFFFFFFFA),
      borderRadius: BorderRadius.circular(16.r),
      boxShadow: const [BoxShadow(color: Color(0x0D000000), blurRadius: 10)],
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Status Gizi Hari Ini',
                  style: TextStyle(
                    fontFamily: 'PlusJakartaSans',
                    fontSize: 18.sp,
                    fontWeight: FontWeight.w600,
                    color: const Color(0xFF202020),
                  ),
                ),
                SizedBox(height: 13.h),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      '0',
                      style: TextStyle(
                        fontSize: 24.sp,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    Text(
                      ' / ${data.targetCalories.toMacroFormat()} kcal',
                      style: TextStyle(
                        fontFamily: 'PlusJakartaSans',
                        fontSize: 14.sp,
                        color: const Color(0xFF6A6A6A),
                        height: 1.5,
                      ),
                    ),
                  ],
                ),
              ],
            ),
            _badge(
              'Belum ada data',
              const Color(0x33D2D2D2),
              const Color(0xFF6A6A6A),
            ),
          ],
        ),
        SizedBox(height: 20.h),
        Row(
          children: [
            _macro('Protein', data.protein, data.targetProtein),
            SizedBox(width: 4.w),
            _macro('Lemak', data.fat, data.targetFat),
            SizedBox(width: 4.w),
            _macro('Karbo', data.carbohydrate, data.targetCarbohydrate),
          ],
        ),
      ],
    ),
  );

  Widget _macro(String label, double value, double target) => Expanded(
    child: Container(
      padding: EdgeInsets.all(8.w),
      decoration: BoxDecoration(
        color: const Color(0x33D2D2D2),
        borderRadius: BorderRadius.circular(12.r),
      ),
      child: Column(
        children: [
          Text(
            label,
            style: TextStyle(fontSize: 14.sp, fontWeight: FontWeight.w600),
          ),
          SizedBox(height: 4.h),
          Text(
            '${value.toMacroFormat()}g/${target.toMacroFormat()}g',
            style: TextStyle(
              fontFamily: 'PlusJakartaSans',
              fontSize: 10.sp,
              color: const Color(0xFF6A6A6A),
              height: 1.5,
            ),
          ),
          SizedBox(height: 10.h),
          Container(
            height: 8.h,
            decoration: BoxDecoration(
              color: const Color(0xFFD2D2D2),
              borderRadius: BorderRadius.circular(8.r),
            ),
          ),
        ],
      ),
    ),
  );
  Widget _badge(String text, Color bg, Color fg) => Container(
    padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 6.h),
    decoration: BoxDecoration(
      color: bg,
      borderRadius: BorderRadius.circular(100.r),
    ),
    child: Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 6.w,
          height: 6.w,
          decoration: BoxDecoration(color: fg, shape: BoxShape.circle),
        ),
        SizedBox(width: 6.w),
        Text(
          text,
          style: TextStyle(
            fontFamily: 'PlusJakartaSans',
            fontSize: 12.sp,
            fontWeight: FontWeight.w500,
            color: fg,
          ),
        ),
      ],
    ),
  );
  Widget _alert(bool urgent, Color accent, Color bg) => Container(
    padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 12.h),
    decoration: BoxDecoration(
      color: bg,
      border: Border.all(color: accent, width: .5),
      borderRadius: BorderRadius.circular(16.r),
      boxShadow: const [BoxShadow(color: Color(0x0D000000), blurRadius: 10)],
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
            SizedBox(width: 6.w),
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
  );
}
