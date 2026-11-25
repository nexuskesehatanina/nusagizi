import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:nusagizi/core/config/assets/app_vectors.dart';
import 'package:nusagizi/core/widgets/headers/header_primary_features.dart';
import 'package:nusagizi/features/mother/home/domain/entities/child_header_entity.dart';
import 'package:nusagizi/features/mother/nutrition/domain/entities/nutrition_today_entity.dart';

class OutsideAgeMenuWidget extends StatelessWidget {
  final ChildHeaderEntity child;
  final NutritionTodayEntity data;
  final VoidCallback onPickerTapped;
  final List<Widget> actions;

  const OutsideAgeMenuWidget({
    super.key,
    required this.child,
    required this.data,
    required this.onPickerTapped,
    required this.actions,
  });

  @override
  Widget build(BuildContext context) {
    final age = data.ageMonths;
    final agePosition = age == null
        ? 0.0
        : ((age - 6) / 54).clamp(0.0, 1.0).toDouble();

    return Scaffold(
      backgroundColor: const Color(0xFFFAFAFA),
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
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Container(
                padding: EdgeInsets.fromLTRB(20.w, 24.h, 20.w, 20.h),
                decoration: BoxDecoration(
                  color: const Color(0xFFFFFFFA),
                  borderRadius: BorderRadius.circular(16.r),
                  boxShadow: const [
                    BoxShadow(color: Color(0x0D000000), blurRadius: 10),
                  ],
                ),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Program Menu Anak',
                          style: TextStyle(
                            fontFamily: 'PlusJakartaSans',
                            fontSize: 18.sp,
                            fontWeight: FontWeight.w600,
                            color: const Color(0xFF202020),
                          ),
                        ),
                        Container(
                          height: 26.h,
                          padding: EdgeInsets.symmetric(horizontal: 8.w),
                          decoration: BoxDecoration(
                            color: const Color(0x1AF97316),
                            borderRadius: BorderRadius.circular(100.r),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Container(
                                width: 6.w,
                                height: 6.w,
                                decoration: const BoxDecoration(
                                  color: Color(0xFFF97316),
                                  shape: BoxShape.circle,
                                ),
                              ),
                              SizedBox(width: 6.w),
                              Text(
                                'Di luar rentang',
                                style: TextStyle(
                                  fontFamily: 'PlusJakartaSans',
                                  fontSize: 12.sp,
                                  fontWeight: FontWeight.w500,
                                  color: const Color(0xFFF97316),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 16.h),
                    Row(
                      children: [
                        Container(
                          width: 44.w,
                          height: 44.w,
                          decoration: BoxDecoration(
                            color: const Color(0xFFEAF7EE),
                            borderRadius: BorderRadius.circular(12.r),
                          ),
                          child: Icon(
                            Icons.calendar_month_rounded,
                            size: 24.sp,
                            color: const Color(0xFF2AB657),
                          ),
                        ),
                        SizedBox(width: 13.w),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Usia ${child.name} ${age ?? '-'} bulan',
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: TextStyle(
                                  fontFamily: 'PlusJakartaSans',
                                  fontSize: 16.sp,
                                  fontWeight: FontWeight.w600,
                                  color: const Color(0xFF202020),
                                ),
                              ),
                              SizedBox(height: 2.h),
                              Text(
                                'Program menu tersedia untuk anak usia 6 sampai 59 bulan.',
                                style: TextStyle(
                                  fontFamily: 'PlusJakartaSans',
                                  fontSize: 10.sp,
                                  fontWeight: FontWeight.w500,
                                  color: const Color(0xFF6A6A6A),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 16.h),
                    LayoutBuilder(
                      builder: (context, constraints) => Column(
                        children: [
                          SizedBox(
                            height: 12.h,
                            child: Stack(
                              clipBehavior: Clip.none,
                              children: [
                                Align(
                                  alignment: Alignment.center,
                                  child: Container(
                                    height: 8.h,
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(
                                        100.r,
                                      ),
                                      gradient: const LinearGradient(
                                        colors: [
                                          Color(0xFFD9D9D9),
                                          Color(0xFFD9D9D9),
                                          Color(0xFFAAE2BC),
                                          Color(0xFFAAE2BC),
                                          Color(0xFFD9D9D9),
                                        ],
                                        stops: [0, .1, .1, .9, .9],
                                      ),
                                    ),
                                  ),
                                ),
                                Positioned(
                                  left:
                                      (constraints.maxWidth - 10.w) *
                                      agePosition,
                                  top: 1.h,
                                  child: Container(
                                    width: 10.w,
                                    height: 10.w,
                                    decoration: const BoxDecoration(
                                      color: Color(0xFFF97316),
                                      shape: BoxShape.circle,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          SizedBox(height: 2.h),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              _rangeLabel('6 bulan'),
                              _rangeLabel('60 bulan'),
                            ],
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: 12.h),
                    Container(
                      width: double.infinity,
                      padding: EdgeInsets.all(12.w),
                      decoration: BoxDecoration(
                        color: const Color(0x33D2D2D2),
                        borderRadius: BorderRadius.circular(12.r),
                      ),
                      child: Column(
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                              const Icon(
                                Icons.info_outline_rounded,
                                size: 16,
                                color: Color(0xFF6A6A6A),
                              ),
                              SizedBox(width: 8.w),
                              Text(
                                'Keterangan rentang usia',
                                style: TextStyle(
                                  fontFamily: 'PlusJakartaSans',
                                  fontSize: 14.sp,
                                  fontWeight: FontWeight.w600,
                                  color: const Color(0xFF202020),
                                ),
                              ),
                            ],
                          ),
                          SizedBox(height: 8.h),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              _legend(
                                const Color(0xFFD9D9D9),
                                'Diluar cakupan',
                              ),
                              _legend(const Color(0xFFAAE2BC), 'Usia didukung'),
                              _legend(
                                const Color(0xFFF97316),
                                'Usia ${child.name}',
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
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
                  _statusBadge('Tidak tersedia'),
                ],
              ),
              SizedBox(height: 20.h),
              Container(
                padding: EdgeInsets.all(24.w),
                decoration: BoxDecoration(
                  color: const Color(0xFFFFFFFA),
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
                      padding: EdgeInsets.symmetric(
                        horizontal: 20.w,
                        vertical: 12.h,
                      ),
                      decoration: BoxDecoration(
                        color: const Color(0x33D2D2D2),
                        border: Border.all(
                          color: const Color(0xFF6A6A6A),
                          width: .5,
                        ),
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
              SizedBox(height: 16.h),
              Text(
                'Anda tetap dapat memantau pertumbuhan dan status gizi ${child.name} dari profil anak.',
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

  Widget _rangeLabel(String text) => Text(
    text,
    style: TextStyle(
      fontFamily: 'PlusJakartaSans',
      fontSize: 10.sp,
      fontWeight: FontWeight.w500,
      color: const Color(0xFF6A6A6A),
    ),
  );

  Widget _legend(Color color, String text) => Row(
    mainAxisSize: MainAxisSize.min,
    children: [
      Container(
        width: 8.w,
        height: 8.w,
        decoration: BoxDecoration(color: color, shape: BoxShape.circle),
      ),
      SizedBox(width: 4.w),
      Text(
        text,
        style: TextStyle(
          fontFamily: 'PlusJakartaSans',
          fontSize: 10.sp,
          fontWeight: FontWeight.w500,
          color: const Color(0xFF6A6A6A),
        ),
      ),
    ],
  );

  Widget _statusBadge(String text) => Container(
    height: 26.h,
    padding: EdgeInsets.symmetric(horizontal: 8.w),
    decoration: BoxDecoration(
      color: const Color(0x33D2D2D2),
      borderRadius: BorderRadius.circular(100.r),
    ),
    child: Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 6.w,
          height: 6.w,
          decoration: const BoxDecoration(
            color: Color(0xFFD2D2D2),
            shape: BoxShape.circle,
          ),
        ),
        SizedBox(width: 6.w),
        Text(
          text,
          style: TextStyle(
            fontFamily: 'PlusJakartaSans',
            fontSize: 12.sp,
            fontWeight: FontWeight.w500,
            color: const Color(0xFF6A6A6A),
          ),
        ),
      ],
    ),
  );
}
