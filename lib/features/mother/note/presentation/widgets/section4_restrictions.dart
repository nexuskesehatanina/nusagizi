import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nusagizi/features/mother/note/presentation/cubit/medical_notes_form_cubit.dart';
import 'package:nusagizi/features/mother/note/presentation/cubit/medical_notes_form_state.dart';
import 'package:nusagizi/features/mother/note/presentation/widgets/add_priority_bottom_sheet.dart';

class Section4Restrictions extends StatefulWidget {
  const Section4Restrictions({super.key});

  @override
  State<Section4Restrictions> createState() => _Section4RestrictionsState();
}

class _Section4RestrictionsState extends State<Section4Restrictions> {
  // Controllers untuk input field
  final TextEditingController _prohibitionController = TextEditingController();
  final TextEditingController _spiceController = TextEditingController();
  final TextEditingController _cookingMethodController =
      TextEditingController();

  // Static data for restriction bottom sheets
  static const List<String> _prohibitedIngredients = [
    'Daging Sapi',
    'Daging Ayam',
    'Hati Sapi',
    'Hati Ayam',
    'Ikan Bandeng',
    'Ikan Bawal',
    'Ikan Cakalang',
    'Ikan Kembung',
    'Ikan Lele',
    'Ikan Mas',
    'Ikan Mujahir',
    'Ikan Nila',
    'Ikan Patin',
    'Ikan Sarden',
    'Ikan Teri',
    'Tahu',
    'Telur Ayam',
    'Tempe',
    'Udang',
  ];

  static const List<String> _prohibitedSpices = [
    'Air',
    'Air Jeruk Nipis',
    'Baking Powder',
    'Bawang Merah',
    'Bawang Putih',
    'Daun Bawang',
    'Daun Salam',
    'Garam',
    'Gula',
    'Jahe',
    'Jeruk Nipis',
    'Kayu Manis',
    'Kayu Manis Batang',
    'Ketumbar',
    'Kunyit',
    'Lemon',
    'Lengkuas',
    'Merica',
    'Nanas',
  ];

  static const List<String> _prohibitedCookingMethods = [
    'Kukus',
    'Rebus',
    'Tumis',
    'Goreng',
    'Orak Arik',
    'Panggang',
  ];

  @override
  void dispose() {
    _prohibitionController.dispose();
    _spiceController.dispose();
    _cookingMethodController.dispose();
    super.dispose();
  }

  void _showProhibitedIngredientsSheet() {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => AddPriorityBottomSheet.prohibitedIngredients(
        onAdd: (restriction) {
          context.read<MedicalNoteFormCubit>().addProhibition(
            restriction.restrictionName,
          );
        },
        title: 'Pilih Bahan Pantangan',
        description:
            'Bahan terpilih tidak akan dipakai sebagai bahan utama, pengganti, maupun selingan.',
        restrictionItems: _prohibitedIngredients,
        searchHint: 'Cari bahan, contoh pisang atau tahu',
      ),
    );
  }

  void _showProhibitedSpicesSheet() {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => AddPriorityBottomSheet.prohibitedSpices(
        onAdd: (restriction) {
          context.read<MedicalNoteFormCubit>().addSpice(
            restriction.restrictionName,
          );
        },
        title: 'Pilih Bumbu yang Dihindari',
        description:
            'Garam atau Gula yang dipilih akan membuat batas menjadi 0 gram.',
        restrictionItems: _prohibitedSpices,
        searchHint: 'Cari bumbu, contoh ketumbar',
      ),
    );
  }

  void _showProhibitedCookingMethodsSheet() {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => AddPriorityBottomSheet.prohibitedCookingMethods(
        onAdd: (restriction) {
          context.read<MedicalNoteFormCubit>().addCookingMethod(
            restriction.restrictionName,
          );
        },
        title: 'Pilih Cara Masak yang Dihindari',
        description: 'Maksimal pilih 4 agar menu masih dapat diolah.',
        restrictionItems: _prohibitedCookingMethods,
        maxSelection: 4,
      ),
    );
  }

  void _addProhibition() {
    final value = _prohibitionController.text.trim();
    if (value.isNotEmpty) {
      context.read<MedicalNoteFormCubit>().addProhibition(value);
      _prohibitionController.clear();
    }
  }

  void _addSpice() {
    final value = _spiceController.text.trim();
    if (value.isNotEmpty) {
      context.read<MedicalNoteFormCubit>().addSpice(value);
      _spiceController.clear();
    }
  }

  void _addCookingMethod() {
    final value = _cookingMethodController.text.trim();
    if (value.isNotEmpty) {
      context.read<MedicalNoteFormCubit>().addCookingMethod(value);
      _cookingMethodController.clear();
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<MedicalNoteFormCubit, MedicalNoteFormState>(
      builder: (context, state) {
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
                      '3',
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
                          'Pantangan',
                          style: TextStyle(
                            fontFamily: 'PlusJakartaSans',
                            fontSize: 16.sp,
                            fontWeight: FontWeight.w600,
                            color: const Color(0xFF202020),
                          ),
                        ),
                        SizedBox(height: 4.h),
                        Text(
                          'Bahan, bumbu, cara masak yang wajib dihindari',
                          style: TextStyle(
                            fontFamily: 'PlusJakartaSans',
                            fontSize: 12.sp,
                            fontWeight: FontWeight.w500,
                            color: const Color(0xFF909090),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              SizedBox(height: 24.h),

              // Pantangan Section
              _buildRestrictionCategory(
                icon: Icons.cancel,
                iconColor: const Color(0xFFDA2B1E),
                title: 'Pantangan,',
                description: 'hindari makanan ini',
                titleColor: const Color(0xFFDA2B1E),
                chipColor: const Color(0xFFDA2B1E),
                chipBgColor: const Color(0xFFFFE6ED),
                items: state.prohibitions,
                controller: _prohibitionController,
                placeholder: 'Contoh: Udang',
                onAdd: _addProhibition,
                onAddFromSheet: _showProhibitedIngredientsSheet,
                onRemove: (item) {
                  context.read<MedicalNoteFormCubit>().removeProhibition(item);
                },
              ),

              // Divider
              Padding(
                padding: EdgeInsets.symmetric(vertical: 12.h),
                child: Divider(color: Colors.grey.shade200, height: 1),
              ),

              // Bumbu Section
              _buildRestrictionCategory(
                icon: Icons.warning_amber_rounded,
                iconColor: const Color(0xFFF97316),
                title: 'Bumbu,',
                description: 'hindari bumbu berikut',
                titleColor: const Color(0xFFF97316),
                chipColor: const Color(0xFFF97316),
                chipBgColor: const Color(0xFFFED7AA),
                items: state.spices,
                controller: _spiceController,
                placeholder: 'Contoh: Kecap',
                onAdd: _addSpice,
                onAddFromSheet: _showProhibitedSpicesSheet,
                onRemove: (item) {
                  context.read<MedicalNoteFormCubit>().removeSpice(item);
                },
              ),

              // Divider
              Padding(
                padding: EdgeInsets.symmetric(vertical: 12.h),
                child: Divider(color: Colors.grey.shade200, height: 1),
              ),

              // Cara Masak Section
              _buildRestrictionCategory(
                icon: Icons.warning_amber_rounded,
                iconColor: const Color(0xFFFFC53C),
                title: 'Cara Masak,',
                description: 'hindari cara masak berikut',
                titleColor: const Color(0xFFFFC53C),
                chipColor: const Color(0xFFFFC53C),
                chipBgColor: const Color(0xFFFFC53C).withValues(alpha: 0.2),
                items: state.cookingMethods,
                controller: _cookingMethodController,
                placeholder: 'Contoh: Deep fry',
                onAdd: _addCookingMethod,
                onAddFromSheet: _showProhibitedCookingMethodsSheet,
                onRemove: (item) {
                  context.read<MedicalNoteFormCubit>().removeCookingMethod(
                    item,
                  );
                },
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildRestrictionCategory({
    required IconData icon,
    required Color iconColor,
    required String title,
    required String description,
    required Color titleColor,
    required Color chipColor,
    required Color chipBgColor,
    required List<String> items,
    required TextEditingController controller,
    required String placeholder,
    required VoidCallback onAdd,
    required VoidCallback onAddFromSheet,
    required Function(String) onRemove,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Title with icon
        Row(
          children: [
            Icon(icon, color: iconColor, size: 10.sp),
            SizedBox(width: 8.w),
            Text(
              title,
              style: TextStyle(
                fontFamily: 'PlusJakartaSans',
                fontSize: 14.sp,
                fontWeight: FontWeight.w600,
                color: titleColor,
              ),
            ),
            SizedBox(width: 4.w),
            Text(
              description,
              style: TextStyle(
                fontFamily: 'PlusJakartaSans',
                fontSize: 12.sp,
                fontWeight: FontWeight.w500,
                color: const Color(0xFF909090),
              ),
            ),
          ],
        ),
        SizedBox(height: 12.h),

        // Chips display
        if (items.isNotEmpty) ...[
          Wrap(
            spacing: 8.w,
            runSpacing: 8.h,
            children: items.map((item) {
              return _buildChip(
                label: item,
                color: chipColor,
                bgColor: chipBgColor,
                onRemove: () => onRemove(item),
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
                controller: controller,
                style: TextStyle(
                  fontFamily: 'PlusJakartaSans',
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w500,
                  color: const Color(0xFF202020),
                ),
                decoration: InputDecoration(
                  hintText: placeholder,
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
                textInputAction: TextInputAction.done,
                onSubmitted: (_) => onAdd(),
              ),
            ),
            SizedBox(width: 8.w),
            InkWell(
              onTap: onAddFromSheet,
              child: Container(
                width: 44.w,
                height: 44.w,
                decoration: BoxDecoration(
                  color: const Color(0xFFD2D2D2).withValues(alpha: 0.2),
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
        SizedBox(height: 8.h),

        // Hint text
        Text(
          'Tekan + untuk memilih dari daftar',
          style: TextStyle(
            fontFamily: 'PlusJakartaSans',
            color: const Color(0xFF909090),
            fontSize: 12.sp,
            fontWeight: FontWeight.w400,
            height: 1.5,
          ),
        ),
      ],
    );
  }

  Widget _buildChip({
    required String label,
    required Color color,
    required Color bgColor,
    required VoidCallback onRemove,
  }) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 6.h),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(100.r),
        border: Border.all(color: color, width: 0.5),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            label,
            style: TextStyle(
              fontFamily: 'PlusJakartaSans',
              color: color,
              fontSize: 12.sp,
              fontWeight: FontWeight.w500,
            ),
          ),
          SizedBox(width: 8.w),
          InkWell(
            onTap: onRemove,
            child: Icon(Icons.close, color: color, size: 10.sp),
          ),
        ],
      ),
    );
  }
}
