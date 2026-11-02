import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nusagizi/core/utils/number_extension.dart';
import 'package:nusagizi/core/widgets/calendar/custom_date_picker_field.dart';
import 'package:nusagizi/features/mother/note/presentation/cubit/medical_notes_form_cubit.dart';
import 'package:nusagizi/features/mother/note/presentation/cubit/medical_notes_form_state.dart';

class Section2BasicTargets extends StatefulWidget {
  const Section2BasicTargets({super.key});

  @override
  State<Section2BasicTargets> createState() => _Section2BasicTargetsState();
}

class _Section2BasicTargetsState extends State<Section2BasicTargets> {
  final TextEditingController _textureController = TextEditingController();

  @override
  void dispose() {
    _textureController.dispose();
    super.dispose();
  }

  void _addTexture() {
    final value = _textureController.text.trim();
    if (value.isNotEmpty) {
      context.read<MedicalNoteFormCubit>().addTexture(value);
      _textureController.clear();
    }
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
                  '1',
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
                      'Target Dasar',
                      style: TextStyle(
                        fontFamily: 'PlusJakartaSans',
                        fontSize: 16.sp,
                        fontWeight: FontWeight.w600,
                        color: const Color(0xFF202020),
                      ),
                    ),
                    SizedBox(height: 4.h),
                    Text(
                      'Periode program dan kebutuhan gizi harian anak',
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

          // Durasi Program
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Durasi Program',
                style: TextStyle(
                  fontFamily: 'PlusJakartaSans',
                  fontSize: 16.sp,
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
          SizedBox(height: 16.h),
          BlocBuilder<MedicalNoteFormCubit, MedicalNoteFormState>(
            builder: (context, state) {
              return Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Tanggal mulai',
                          style: TextStyle(
                            fontFamily: 'PlusJakartaSans',
                            fontSize: 14.sp,
                            fontWeight: FontWeight.w600,
                            color: const Color(0xFF6A6A6A),
                          ),
                        ),
                        SizedBox(height: 12.h),
                        CustomDatePickerField(
                          initialDate: state.periodStart,
                          hint: 'dd/mm/yyyy',
                          iconOnLeft: true,
                          useFullFormat: false,
                          onDateSelected: (date) => context
                              .read<MedicalNoteFormCubit>()
                              .setPeriodStart(date),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(width: 8.w),
                  Padding(
                    padding: EdgeInsets.only(top: 50.h),
                    child: Text(
                      's/d',
                      style: TextStyle(
                        fontFamily: 'PlusJakartaSans',
                        fontSize: 12.sp,
                        fontWeight: FontWeight.w400,
                        color: const Color(0xFF909090),
                      ),
                    ),
                  ),
                  SizedBox(width: 8.w),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Tanggal berakhir',
                          style: TextStyle(
                            fontFamily: 'PlusJakartaSans',
                            fontSize: 14.sp,
                            fontWeight: FontWeight.w600,
                            color: const Color(0xFF6A6A6A),
                          ),
                        ),
                        SizedBox(height: 12.h),
                        CustomDatePickerField(
                          initialDate: state.periodEnd,
                          hint: 'dd/mm/yyyy',
                          iconOnLeft: true,
                          useFullFormat: false,
                          onDateSelected: (date) => context
                              .read<MedicalNoteFormCubit>()
                              .setPeriodEnd(date),
                        ),
                      ],
                    ),
                  ),
                ],
              );
            },
          ),
          SizedBox(height: 24.h),

          // Target Gizi Harian
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Target Gizi Harian',
                style: TextStyle(
                  fontFamily: 'PlusJakartaSans',
                  fontSize: 16.sp,
                  fontWeight: FontWeight.w600,
                  color: const Color(0xFF202020),
                ),
              ),
              Text(
                'Wajib',
                style: TextStyle(
                  fontFamily: 'PlusJakartaSans',
                  color: const Color(0xFFDA2B1E),
                  fontSize: 10.sp,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
          SizedBox(height: 4.h),
          Text(
            'Isi jika dokter menyebutkan angkanya',
            style: TextStyle(
              fontFamily: 'PlusJakartaSans',
              color: const Color(0xFF909090),
              fontSize: 12.sp,
              fontWeight: FontWeight.w400,
            ),
          ),
          SizedBox(height: 16.h),
          BlocBuilder<MedicalNoteFormCubit, MedicalNoteFormState>(
            builder: (context, state) {
              return GridView.count(
                crossAxisCount: 2,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                crossAxisSpacing: 16,
                mainAxisSpacing: 16,
                childAspectRatio: 0.85,
                children: [
                  _buildNutritionCard(
                    'Kalori',
                    'kkal/hari',
                    Icons.local_fire_department,
                    const Color(0xFFFFE6ED),
                    Colors.red,
                    state.calories,
                    10.0,
                    (val) =>
                        context.read<MedicalNoteFormCubit>().setCalories(val),
                  ),
                  _buildNutritionCard(
                    'Protein',
                    'g/hari',
                    Icons.egg_alt,
                    const Color(0xFFFED7AA),
                    Colors.orange,
                    state.protein,
                    1.0,
                    (val) =>
                        context.read<MedicalNoteFormCubit>().setProtein(val),
                  ),
                  _buildNutritionCard(
                    'Lemak',
                    'g/hari',
                    Icons.water_drop,
                    const Color(0xFFE3F3E8),
                    Colors.green,
                    state.fat,
                    1.0,
                    (val) => context.read<MedicalNoteFormCubit>().setFat(val),
                  ),
                  _buildNutritionCard(
                    'Karbohidrat',
                    'g/hari',
                    Icons.grass,
                    const Color(0xFFE7F1FF),
                    Colors.blue,
                    state.carbs,
                    1.0,
                    (val) => context.read<MedicalNoteFormCubit>().setCarbs(val),
                  ),
                ],
              );
            },
          ),
          SizedBox(height: 24.h),

          // Tekstur Makanan
          BlocBuilder<MedicalNoteFormCubit, MedicalNoteFormState>(
            builder: (context, state) {
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Tekstur Makanan',
                        style: TextStyle(
                          fontFamily: 'PlusJakartaSans',
                          fontSize: 16.sp,
                          fontWeight: FontWeight.w600,
                          color: const Color(0xFF202020),
                        ),
                      ),
                      Text(
                        'Wajib',
                        style: TextStyle(
                          fontFamily: 'PlusJakartaSans',
                          color: const Color(0xFFDA2B1E),
                          fontSize: 10.sp,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 4.h),
                  Text(
                    'Ketik lalu tekan + untuk menambah',
                    style: TextStyle(
                      fontFamily: 'PlusJakartaSans',
                      color: const Color(0xFF909090),
                      fontSize: 12.sp,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                  SizedBox(height: 12.h),

                  // Chips display
                  if (state.textures.isNotEmpty) ...[
                    Wrap(
                      spacing: 8.w,
                      runSpacing: 8.h,
                      children: state.textures.map((texture) {
                        return _buildTextureChip(
                          label: texture,
                          onRemove: () {
                            context.read<MedicalNoteFormCubit>().removeTexture(
                              texture,
                            );
                          },
                        );
                      }).toList(),
                    ),
                    SizedBox(height: 8.h),
                  ],

                  // Input field + Add button
                  Row(
                    children: [
                      Expanded(
                        child: TextField(
                          controller: _textureController,
                          style: TextStyle(
                            fontFamily: 'PlusJakartaSans',
                            fontSize: 14.sp,
                            fontWeight: FontWeight.w500,
                            color: const Color(0xFF202020),
                          ),
                          decoration: InputDecoration(
                            hintText: 'Contoh: Berkuah',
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
                              borderSide: const BorderSide(
                                color: Color(0xFFD2D2D2),
                              ),
                            ),
                            enabledBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(8.r),
                              borderSide: const BorderSide(
                                color: Color(0xFFD2D2D2),
                              ),
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(8.r),
                              borderSide: const BorderSide(
                                color: Color(0xFF00A735),
                              ),
                            ),
                          ),
                          textInputAction: TextInputAction.done,
                          onSubmitted: (_) => _addTexture(),
                        ),
                      ),
                      SizedBox(width: 8.w),
                      InkWell(
                        onTap: _addTexture,
                        child: Container(
                          width: 44.w,
                          height: 44.w,
                          decoration: BoxDecoration(
                            color: const Color(
                              0xFFD2D2D2,
                            ).withValues(alpha: 0.2),
                            borderRadius: BorderRadius.circular(8.r),
                            border: Border.all(
                              color: const Color(0xFFD2D2D2),
                              width: 0.5,
                            ),
                          ),
                          child: Icon(
                            Icons.add,
                            color: const Color(0xFF909090),
                            size: 20.sp,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildNutritionCard(
    String title,
    String unit,
    IconData icon,
    Color iconBg,
    Color iconColor,
    double value,
    double step,
    ValueChanged<double> onChanged,
  ) {
    return Container(
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        color: const Color(0xFFFFFFFA),
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(
          color: const Color(0xFFD2D2D2).withValues(alpha: 0.2),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 44.w,
            height: 44.w,
            decoration: BoxDecoration(
              color: iconBg,
              borderRadius: BorderRadius.circular(23.r),
            ),
            child: Icon(icon, color: iconColor, size: 20.sp),
          ),
          SizedBox(height: 8.h),
          Text(
            title,
            style: TextStyle(
              fontFamily: 'PlusJakartaSans',
              fontSize: 12.sp,
              color: const Color(0xFF6A6A6A),
              fontWeight: FontWeight.w500,
            ),
          ),
          SizedBox(height: 8.h),
          Container(
            height: 32.h,
            decoration: BoxDecoration(
              color: const Color(0xFFFAFAFA),
              borderRadius: BorderRadius.circular(8.r),
              border: Border.all(
                color: const Color(0xFFD2D2D2).withValues(alpha: 0.2),
              ),
            ),
            child: Row(
              children: [
                InkWell(
                  onTap: () {
                    onChanged(value - step);
                  },
                  child: SizedBox(
                    width: 30.w,
                    height: 32.h,
                    child: Icon(
                      Icons.remove,
                      size: 12.sp,
                      color: const Color(0xFF202020),
                    ),
                  ),
                ),
                Expanded(
                  child: InkWell(
                    onTap: () =>
                        _showInputDialog(title, unit, value, onChanged),
                    child: Center(
                      child: Text(
                        value.toMacroFormat(),
                        style: TextStyle(
                          fontFamily: 'PlusJakartaSans',
                          fontSize: 12.sp,
                          fontWeight: FontWeight.w500,
                          color: const Color(0xFF202020),
                        ),
                      ),
                    ),
                  ),
                ),
                InkWell(
                  onTap: () => onChanged(value + step),
                  child: Container(
                    width: 30.w,
                    height: 32.h,
                    decoration: BoxDecoration(
                      color: iconBg,
                      borderRadius: BorderRadius.horizontal(
                        right: Radius.circular(8.r),
                      ),
                    ),
                    child: Icon(Icons.add, size: 12.sp, color: iconColor),
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: 4.h),
          Text(
            unit,
            style: TextStyle(
              fontFamily: 'PlusJakartaSans',
              fontSize: 12.sp,
              color: const Color(0xFF909090),
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  void _showInputDialog(
    String title,
    String unit,
    double value,
    ValueChanged<double> onChanged,
  ) {
    final controller = TextEditingController(
      text: value == 0 ? '' : value.toMacroFormat(),
    );

    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: Colors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20.r),
        ),
        title: Text(
          'Target $title',
          style: TextStyle(
            fontFamily: 'PlusJakartaSans',
            fontWeight: FontWeight.w700,
            fontSize: 16.sp,
            color: Colors.black87,
          ),
        ),
        content: TextField(
          controller: controller,
          autofocus: true,
          keyboardType: const TextInputType.numberWithOptions(decimal: true),
          style: const TextStyle(
            fontFamily: 'PlusJakartaSans',
            fontWeight: FontWeight.w500,
          ),
          decoration: InputDecoration(
            hintText: '0',
            suffixText: unit,
            suffixStyle: TextStyle(
              fontFamily: 'PlusJakartaSans',
              fontSize: 12.sp,
              color: Colors.grey.shade600,
            ),
            filled: true,
            fillColor: Colors.grey.shade50,
            contentPadding: EdgeInsets.symmetric(
              horizontal: 16.w,
              vertical: 12.h,
            ),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12.r),
              borderSide: BorderSide(color: Colors.grey.shade300),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12.r),
              borderSide: BorderSide(color: Colors.grey.shade300),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12.r),
              borderSide: const BorderSide(
                color: Color(0xFF00A735),
                width: 1.5,
              ),
            ),
          ),
          onSubmitted: (_) {
            onChanged(
              double.tryParse(controller.text.trim().replaceAll(',', '.')) ??
                  0.0,
            );
            Navigator.pop(ctx);
          },
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: Text(
              'Batal',
              style: TextStyle(
                fontFamily: 'PlusJakartaSans',
                fontWeight: FontWeight.w600,
                fontSize: 13.sp,
                color: Colors.grey.shade700,
              ),
            ),
          ),
          FilledButton(
            onPressed: () {
              onChanged(
                double.tryParse(controller.text.trim().replaceAll(',', '.')) ??
                    0.0,
              );
              Navigator.pop(ctx);
            },
            style: FilledButton.styleFrom(
              backgroundColor: const Color(0xFF00A735),
            ),
            child: Text(
              'Simpan',
              style: TextStyle(
                fontFamily: 'PlusJakartaSans',
                fontWeight: FontWeight.w600,
                fontSize: 13.sp,
                color: Colors.white,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

Widget _buildTextureChip({
  required String label,
  required VoidCallback onRemove,
}) {
  return Container(
    padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 6.h),
    decoration: BoxDecoration(
      color: const Color(0xFF00A735).withValues(alpha: 0.1),
      borderRadius: BorderRadius.circular(100.r),
      border: Border.all(color: const Color(0xFF00A735), width: 0.5),
    ),
    child: Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          label,
          style: TextStyle(
            fontFamily: 'PlusJakartaSans',
            color: const Color(0xFF00A735),
            fontSize: 12.sp,
            fontWeight: FontWeight.w500,
          ),
        ),
        SizedBox(width: 8.w),
        InkWell(
          onTap: onRemove,
          child: Icon(Icons.close, color: const Color(0xFF00A735), size: 10.sp),
        ),
      ],
    ),
  );
}
