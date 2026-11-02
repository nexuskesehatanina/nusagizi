import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nusagizi/features/mother/home/domain/entities/child_header_entity.dart';
import 'package:nusagizi/features/mother/note/presentation/cubit/medical_notes_form_cubit.dart';

class Section1ChildProfile extends StatefulWidget {
  final ChildHeaderEntity? selectedChild;
  final VoidCallback onChildPickerTap;

  const Section1ChildProfile({
    super.key,
    required this.selectedChild,
    required this.onChildPickerTap,
  });

  @override
  State<Section1ChildProfile> createState() => _Section1ChildProfileState();
}

class _Section1ChildProfileState extends State<Section1ChildProfile> {
  late final TextEditingController _doctorNameCtrl;
  late final TextEditingController _strNumberCtrl;

  @override
  void initState() {
    super.initState();
    final state = context.read<MedicalNoteFormCubit>().state;
    _doctorNameCtrl = TextEditingController(text: state.doctorName);
    _strNumberCtrl = TextEditingController(text: state.strNumber);
  }

  @override
  void dispose() {
    _doctorNameCtrl.dispose();
    _strNumberCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(20.w),
      decoration: BoxDecoration(
        color: const Color(0xFFFFFFFA),
        borderRadius: BorderRadius.circular(16.r),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 10,
            offset: Offset.zero,
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Pilih Anak',
                style: TextStyle(
                  fontFamily: 'PlusJakartaSans',
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w600,
                  color: const Color(0xFF6A6A6A),
                ),
              ),
              Text(
                'Wajib',
                style: TextStyle(
                  fontFamily: 'PlusJakartaSans',
                  color: const Color(0xFFDA2B1E),
                  fontSize: 12.sp,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
          SizedBox(height: 12.h),
          InkWell(
            onTap: widget.onChildPickerTap,
            child: Container(
              width: double.infinity,
              padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 12.h),
              decoration: BoxDecoration(
                color: const Color(0xFFFFFFFA),
                borderRadius: BorderRadius.circular(8.r),
                border: Border.all(color: const Color(0xFFD2D2D2)),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    widget.selectedChild?.name ?? 'Pilih Anak',
                    style: TextStyle(
                      fontFamily: 'PlusJakartaSans',
                      color: widget.selectedChild == null
                          ? const Color(0xFF909090)
                          : const Color(0xFF202020),
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  Icon(
                    Icons.keyboard_arrow_down,
                    color: const Color(0xFF909090),
                    size: 20.sp,
                  ),
                ],
              ),
            ),
          ),
          SizedBox(height: 8.h),
          Text(
            'Pilih profil anak untuk lanjut mengisi',
            style: TextStyle(
              fontFamily: 'PlusJakartaSans',
              color: const Color(0xFF909090),
              fontSize: 12.sp,
              fontWeight: FontWeight.w400,
            ),
          ),
          SizedBox(height: 16.h),
          Divider(
            height: 1,
            thickness: 1,
            color: const Color(0xFFD2D2D2).withValues(alpha: 0.2),
          ),
          SizedBox(height: 16.h),
          Text(
            'Identitas Dokter',
            style: TextStyle(
              fontFamily: 'PlusJakartaSans',
              fontSize: 16.sp,
              fontWeight: FontWeight.w600,
              color: const Color(0xFF202020),
            ),
          ),
          SizedBox(height: 16.h),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Nama Dokter',
                style: TextStyle(
                  fontFamily: 'PlusJakartaSans',
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w600,
                  color: const Color(0xFF6A6A6A),
                ),
              ),
              Text(
                'Wajib',
                style: TextStyle(
                  fontFamily: 'PlusJakartaSans',
                  color: const Color(0xFFDA2B1E),
                  fontSize: 12.sp,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
          SizedBox(height: 12.h),
          TextField(
            controller: _doctorNameCtrl,
            style: const TextStyle(
              fontFamily: 'PlusJakartaSans',
              fontWeight: FontWeight.w500,
            ),
            decoration: InputDecoration(
              hintText: 'Contoh: dr. Sarah Wijaya',
              hintStyle: TextStyle(
                fontFamily: 'PlusJakartaSans',
                color: const Color(0xFF909090),
                fontSize: 14.sp,
                fontWeight: FontWeight.w500,
              ),
              contentPadding: EdgeInsets.symmetric(
                horizontal: 12.w,
                vertical: 12.h,
              ),
              filled: true,
              fillColor: const Color(0xFFFFFFFA),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8.r),
                borderSide: const BorderSide(color: Color(0xFFD2D2D2)),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8.r),
                borderSide: const BorderSide(color: Color(0xFFD2D2D2)),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8.r),
                borderSide: const BorderSide(color: Color(0xFF00A735)),
              ),
            ),
            onChanged: (value) =>
                context.read<MedicalNoteFormCubit>().setDoctorName(value),
          ),
          SizedBox(height: 16.h),
          Text(
            'Nomor STR',
            style: TextStyle(
              fontFamily: 'PlusJakartaSans',
              fontSize: 14.sp,
              fontWeight: FontWeight.w600,
              color: const Color(0xFF6A6A6A),
            ),
          ),
          SizedBox(height: 12.h),
          TextField(
            controller: _strNumberCtrl,
            style: const TextStyle(
              fontFamily: 'PlusJakartaSans',
              fontWeight: FontWeight.w500,
            ),
            decoration: InputDecoration(
              hintText: 'Contoh: AB12345678910123',
              hintStyle: TextStyle(
                fontFamily: 'PlusJakartaSans',
                color: const Color(0xFF909090),
                fontSize: 14.sp,
                fontWeight: FontWeight.w500,
              ),
              contentPadding: EdgeInsets.symmetric(
                horizontal: 12.w,
                vertical: 12.h,
              ),
              filled: true,
              fillColor: const Color(0xFFFFFFFA),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8.r),
                borderSide: const BorderSide(color: Color(0xFFD2D2D2)),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8.r),
                borderSide: const BorderSide(color: Color(0xFFD2D2D2)),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8.r),
                borderSide: const BorderSide(color: Color(0xFF00A735)),
              ),
            ),
            onChanged: (value) =>
                context.read<MedicalNoteFormCubit>().setStrNumber(value),
          ),
        ],
      ),
    );
  }
}
