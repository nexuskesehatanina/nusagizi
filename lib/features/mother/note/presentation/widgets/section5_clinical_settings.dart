import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nusagizi/core/widgets/calendar/custom_date_picker_field.dart';
import 'package:nusagizi/features/mother/note/presentation/cubit/medical_notes_form_cubit.dart';
import 'package:nusagizi/features/mother/note/presentation/cubit/medical_notes_form_state.dart';

class Section5ClinicalSettings extends StatefulWidget {
  const Section5ClinicalSettings({super.key});

  @override
  State<Section5ClinicalSettings> createState() =>
      _Section5ClinicalSettingsState();
}

class _Section5ClinicalSettingsState extends State<Section5ClinicalSettings> {
  late final TextEditingController _sugarLimitController;
  late final TextEditingController _saltLimitController;
  late final TextEditingController _evaluationTargetController;

  @override
  void initState() {
    super.initState();
    final state = context.read<MedicalNoteFormCubit>().state;
    _sugarLimitController = TextEditingController(text: state.sugarLimit ?? '');
    _saltLimitController = TextEditingController(text: state.saltLimit ?? '');

    _evaluationTargetController = TextEditingController(
      text: state.evaluationTarget,
    );
  }

  @override
  void dispose() {
    _sugarLimitController.dispose();
    _saltLimitController.dispose();
    _evaluationTargetController.dispose();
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
          // Header
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 32.w,
                height: 32.w,
                alignment: Alignment.center,
                decoration: const BoxDecoration(
                  color: Color(0xFF00A735),
                  shape: BoxShape.circle,
                ),
                child: Text(
                  '4',
                  style: TextStyle(
                    fontFamily: 'PlusJakartaSans',
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w600,
                    color: Colors.white,
                  ),
                ),
              ),
              SizedBox(width: 8.w),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Pengaturan Klinis',
                      style: TextStyle(
                        fontFamily: 'PlusJakartaSans',
                        fontSize: 16.sp,
                        fontWeight: FontWeight.w600,
                        color: const Color(0xFF202020),
                      ),
                    ),
                    SizedBox(height: 4.h),
                    Text(
                      'Sesuaikan batas konsumsi berdasarkan kondisi',
                      style: TextStyle(
                        fontFamily: 'PlusJakartaSans',
                        fontSize: 12.sp,
                        fontWeight: FontWeight.w400,
                        color: const Color(0xFF909090),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          SizedBox(height: 24.h),
          // Batas Gula
          Text(
            'Batas Gula',
            style: TextStyle(
              fontFamily: 'PlusJakartaSans',
              fontSize: 14.sp,
              fontWeight: FontWeight.w600,
              color: const Color(0xFF202020),
            ),
          ),
          SizedBox(height: 8.h),
          GestureDetector(
            onTap: () => _showLimitBottomSheet(
              context: context,
              title: 'Batas Gula',
              onSelected: (value) {
                setState(() {
                  _sugarLimitController.text = value;
                });
                context.read<MedicalNoteFormCubit>().setSugarLimit(value);
              },
            ),
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 14.h),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(8.r),
                border: Border.all(color: const Color(0xFFE5E5E5)),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    _sugarLimitController.text.isEmpty
                        ? 'Sesuai target usia'
                        : _sugarLimitController.text,
                    style: TextStyle(
                      fontFamily: 'PlusJakartaSans',
                      fontSize: 14.sp,
                      fontWeight: _sugarLimitController.text.isEmpty
                          ? FontWeight.w400
                          : FontWeight.w500,
                      color: _sugarLimitController.text.isEmpty
                          ? const Color(0xFF909090)
                          : const Color(0xFF202020),
                    ),
                  ),
                  Icon(
                    Icons.arrow_drop_down,
                    color: const Color(0xFF909090),
                    size: 24.sp,
                  ),
                ],
              ),
            ),
          ),
          SizedBox(height: 16.h),

          // Batas Garam
          Text(
            'Batas Garam',
            style: TextStyle(
              fontFamily: 'PlusJakartaSans',
              fontSize: 14.sp,
              fontWeight: FontWeight.w600,
              color: const Color(0xFF202020),
            ),
          ),
          SizedBox(height: 8.h),
          GestureDetector(
            onTap: () => _showLimitBottomSheet(
              context: context,
              title: 'Batas Garam',
              onSelected: (value) {
                setState(() {
                  _saltLimitController.text = value;
                });
                context.read<MedicalNoteFormCubit>().setSaltLimit(value);
              },
            ),
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 14.h),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(8.r),
                border: Border.all(color: const Color(0xFFE5E5E5)),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    _saltLimitController.text.isEmpty
                        ? 'Sesuai target usia'
                        : _saltLimitController.text,
                    style: TextStyle(
                      fontFamily: 'PlusJakartaSans',
                      fontSize: 14.sp,
                      fontWeight: _saltLimitController.text.isEmpty
                          ? FontWeight.w400
                          : FontWeight.w500,
                      color: _saltLimitController.text.isEmpty
                          ? const Color(0xFF909090)
                          : const Color(0xFF202020),
                    ),
                  ),
                  Icon(
                    Icons.arrow_drop_down,
                    color: const Color(0xFF909090),
                    size: 24.sp,
                  ),
                ],
              ),
            ),
          ),
          SizedBox(height: 16.h),

          // Batas Cairan
          Text(
            'Batas Cairan',
            style: TextStyle(
              fontFamily: 'PlusJakartaSans',
              fontSize: 14.sp,
              fontWeight: FontWeight.w600,
              color: const Color(0xFF202020),
            ),
          ),
          SizedBox(height: 8.h),
          BlocBuilder<MedicalNoteFormCubit, MedicalNoteFormState>(
            builder: (context, state) {
              return Container(
                padding: EdgeInsets.all(16.w),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12.r),
                  border: Border.all(color: const Color(0xFFE5E5E5), width: 1),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      height: 48.h,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(8.r),
                        border: Border.all(
                          color: const Color(0xFFE5E5E5),
                          width: 1,
                        ),
                      ),
                      child: Row(
                        children: [
                          // Decrement button
                          GestureDetector(
                            onTap: () => context
                                .read<MedicalNoteFormCubit>()
                                .decrementFluidLimit(),
                            child: Container(
                              width: 48.w,
                              height: 48.h,
                              decoration: BoxDecoration(
                                color: const Color(0xFFFAFAFA),
                                borderRadius: BorderRadius.only(
                                  topLeft: Radius.circular(8.r),
                                  bottomLeft: Radius.circular(8.r),
                                ),
                              ),
                              child: Center(
                                child: Text(
                                  '−',
                                  style: TextStyle(
                                    fontSize: 20.sp,
                                    fontWeight: FontWeight.w400,
                                    color: const Color(0xFF909090),
                                  ),
                                ),
                              ),
                            ),
                          ),
                          // Divider line
                          Container(
                            width: 1,
                            height: 48.h,
                            color: const Color(0xFFE5E5E5),
                          ),
                          // Value (center)
                          Expanded(
                            child: Text(
                              (state.fluidLimit ?? 0).toString(),
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                fontFamily: 'PlusJakartaSans',
                                fontSize: 14.sp,
                                fontWeight: FontWeight.w500,
                                color: const Color(0xFF202020),
                              ),
                            ),
                          ),
                          // Divider line
                          Container(
                            width: 1,
                            height: 48.h,
                            color: const Color(0xFFE5E5E5),
                          ),
                          // Increment button
                          GestureDetector(
                            onTap: () => context
                                .read<MedicalNoteFormCubit>()
                                .incrementFluidLimit(),
                            child: Container(
                              width: 48.w,
                              height: 48.h,
                              decoration: BoxDecoration(
                                color: const Color(0xFFDDEEFF),
                                borderRadius: BorderRadius.only(
                                  topRight: Radius.circular(8.r),
                                  bottomRight: Radius.circular(8.r),
                                ),
                              ),
                              child: Center(
                                child: Text(
                                  '+',
                                  style: TextStyle(
                                    fontSize: 20.sp,
                                    fontWeight: FontWeight.w600,
                                    color: const Color(0xFF2196F3),
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: 12.h),
                    Text(
                      'ml/hari',
                      style: TextStyle(
                        fontFamily: 'PlusJakartaSans',
                        fontSize: 11.sp,
                        fontWeight: FontWeight.w400,
                        color: const Color(0xFF909090),
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
          SizedBox(height: 20.h),

          // Tujuan Intervensi Utama
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text(
                'Tujuan Intervensi Utama',
                style: TextStyle(
                  fontFamily: 'PlusJakartaSans',
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w600,
                  color: const Color(0xFF202020),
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
          BlocBuilder<MedicalNoteFormCubit, MedicalNoteFormState>(
            builder: (context, state) {
              return IntrinsicHeight(
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Expanded(
                      child: _buildRadioChip(
                        title: 'Kejar Tumbuh',
                        value: 'kejar_tumbuh',
                        groupValue: state.interventionGoal,
                        onTap: () => context
                            .read<MedicalNoteFormCubit>()
                            .setInterventionGoal('kejar_tumbuh'),
                      ),
                    ),
                    SizedBox(width: 8.w),
                    Expanded(
                      child: _buildRadioChip(
                        title: 'Makan Cukup\n(Maintenance)',
                        value: 'maintenance',
                        groupValue: state.interventionGoal,
                        onTap: () => context
                            .read<MedicalNoteFormCubit>()
                            .setInterventionGoal('maintenance'),
                      ),
                    ),
                    SizedBox(width: 8.w),
                    Expanded(
                      child: _buildRadioChip(
                        title: 'Penurunan BB',
                        value: 'penurunan_bb',
                        groupValue: state.interventionGoal,
                        onTap: () => context
                            .read<MedicalNoteFormCubit>()
                            .setInterventionGoal('penurunan_bb'),
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
          SizedBox(height: 20.h),

          // Jadwal Cek Ulang (Evaluasi)
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text(
                'Jadwal Cek Ulang (Evaluasi)',
                style: TextStyle(
                  fontFamily: 'PlusJakartaSans',
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w600,
                  color: const Color(0xFF202020),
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
          BlocBuilder<MedicalNoteFormCubit, MedicalNoteFormState>(
            builder: (context, state) {
              return CustomDatePickerField(
                initialDate: state.evaluationDate,
                hint: 'dd/mm/yyyy',
                iconOnLeft: true,
                onDateSelected: (date) => context
                    .read<MedicalNoteFormCubit>()
                    .setEvaluationDate(date),
              );
            },
          ),
          SizedBox(height: 20.h),

          // Target saat Evaluasi
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text(
                'Target saat Evaluasi',
                style: TextStyle(
                  fontFamily: 'PlusJakartaSans',
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w600,
                  color: const Color(0xFF202020),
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
            controller: _evaluationTargetController,
            maxLines: 3,
            style: TextStyle(
              fontFamily: 'PlusJakartaSans',
              fontSize: 14.sp,
              fontWeight: FontWeight.w400,
              color: const Color(0xFF202020),
            ),
            decoration: InputDecoration(
              hintText: 'Berat badan meningkat sesuai kurva pertumbuhan',
              hintStyle: TextStyle(
                fontFamily: 'PlusJakartaSans',
                color: const Color(0xFF909090),
                fontSize: 14.sp,
                fontWeight: FontWeight.w400,
              ),
              contentPadding: EdgeInsets.symmetric(
                horizontal: 16.w,
                vertical: 14.h,
              ),
              filled: true,
              fillColor: Colors.white,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8.r),
                borderSide: const BorderSide(color: Color(0xFFE5E5E5)),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8.r),
                borderSide: const BorderSide(color: Color(0xFFE5E5E5)),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8.r),
                borderSide: const BorderSide(color: Color(0xFF00A735)),
              ),
            ),
            onChanged: (value) =>
                context.read<MedicalNoteFormCubit>().setEvaluationTarget(value),
          ),
          SizedBox(height: 8.h),
          Text(
            'Tuliskan hasil yang terukur dan realistis untuk evaluasi berikutnya.',
            style: TextStyle(
              fontFamily: 'PlusJakartaSans',
              fontSize: 12.sp,
              fontWeight: FontWeight.w400,
              color: const Color(0xFF909090),
            ),
          ),
        ],
      ),
    );
  }

  void _showLimitBottomSheet({
    required BuildContext context,
    required String title,
    required ValueChanged<String> onSelected,
  }) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20.r)),
      ),
      builder: (context) {
        return Padding(
          padding: EdgeInsets.only(top: 12.h, bottom: 24.h),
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

              Padding(
                padding: EdgeInsets.symmetric(horizontal: 20.w),
                child: Text(
                  title,
                  style: TextStyle(
                    fontFamily: 'PlusJakartaSans',
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w600,
                    color: const Color(0xFF202020),
                  ),
                ),
              ),
              SizedBox(height: 16.h),

              InkWell(
                onTap: () {
                  Navigator.pop(context);
                  onSelected('Sesuai target usia');
                },
                child: Container(
                  width: double.infinity,
                  padding: EdgeInsets.symmetric(
                    horizontal: 20.w,
                    vertical: 16.h,
                  ),
                  child: Text(
                    'Sesuai target usia',
                    style: TextStyle(
                      fontFamily: 'PlusJakartaSans',
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w500,
                      color: const Color(0xFF202020),
                    ),
                  ),
                ),
              ),
              Divider(height: 1.h, color: const Color(0xFFE5E5E5)),
              InkWell(
                onTap: () {
                  Navigator.pop(context);
                  onSelected('Dibatasi khusus');
                },
                child: Container(
                  width: double.infinity,
                  padding: EdgeInsets.symmetric(
                    horizontal: 20.w,
                    vertical: 16.h,
                  ),
                  child: Text(
                    'Dibatasi khusus',
                    style: TextStyle(
                      fontFamily: 'PlusJakartaSans',
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w500,
                      color: const Color(0xFF202020),
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildRadioChip({
    required String title,
    required String value,
    required String groupValue,
    required VoidCallback onTap,
  }) {
    final isSelected = groupValue == value;

    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 12.h),
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: isSelected ? const Color(0xFFCCEDD7) : Colors.white,
          borderRadius: BorderRadius.circular(8.r),
          border: Border.all(
            color: isSelected
                ? const Color(0xFF00A735)
                : const Color(0xFFD2D2D2),
            width: 1,
          ),
        ),
        child: Text(
          title,
          textAlign: TextAlign.center,
          style: TextStyle(
            fontFamily: 'PlusJakartaSans',
            fontSize: 11.sp,
            fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
            color: isSelected
                ? const Color(0xFF00A735)
                : const Color(0xFF202020),
            height: 1.3,
          ),
        ),
      ),
    );
  }
}
