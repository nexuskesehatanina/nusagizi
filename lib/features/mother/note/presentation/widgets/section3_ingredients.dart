import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nusagizi/features/mother/note/domain/entities/priority_item_entity.dart';
import 'package:nusagizi/features/mother/note/presentation/cubit/medical_notes_form_cubit.dart';
import 'package:nusagizi/features/mother/note/presentation/cubit/medical_notes_form_state.dart';
import 'package:nusagizi/features/mother/note/presentation/widgets/add_priority_bottom_sheet.dart';

class Section3Ingredients extends StatelessWidget {
  static const _ingredientCategories = [
    'Protein',
    'Karbo',
    'Sayur',
    'Buah',
    'Lemak',
  ];

  static const _ingredientItemsByCategory = {
    'Protein': [
      'Ayam',
      'Ikan lele',
      'Ikan mas',
      'Ikan mujahir',
      'Ikan nila',
      'Ikan patin',
      'Ikan sarden',
      'Ikan teri',
      'Tahu',
      'Telur ayam',
      'Tempe',
      'Udang',
    ],
    'Karbo': [
      'Beras putih',
      'Beras jagung',
      'Beras ketan',
      'Beras merah',
      'Kentang',
      'Singkong',
      'Ubi jalar',
      'Ubi jalar merah',
      'Ubi jalar putih',
      'Ubi jalar ungu',
    ],
    'Sayur': [
      'Bayam',
      'Brokoli',
      'Buncis',
      'Daun singkong',
      'Jagung muda',
      'Kailan',
      'Kangkung',
      'Kemangi',
      'Kol',
      'Labu kuning',
      'Labu siam',
      'Lobak',
      'Mentimun',
      'Oyong',
      'Pakcoy',
      'Sawi',
      'Tauge',
      'Terong',
      'Tomat',
      'Wortel',
    ],
    'Buah': [
      'Alpukat',
      'Apel',
      'Belimbing',
      'Buah naga',
      'Jambu biji',
      'Jeruk manis',
      'Mangga',
      'Melon',
      'Nanas',
      'Nangka',
      'Pepaya',
      'Pisang',
      'Salak',
      'Semangka',
    ],
    'Lemak': ['Minyak goreng', 'Minyak kelapa', 'Minyak zaitun', 'Santan'],
  };

  static const _cookingMethods = [
    'Kukus',
    'Rebus',
    'Tumis',
    'Goreng',
    'Orak arik',
    'Panggang',
  ];

  const Section3Ingredients({super.key});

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
          // Section header with step badge
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 32.w,
                height: 32.w,
                decoration: const BoxDecoration(
                  color: Color(0xFF00A735),
                  shape: BoxShape.circle,
                ),
                child: Center(
                  child: Text(
                    '2',
                    style: TextStyle(
                      fontFamily: 'PlusJakartaSans',
                      fontSize: 16.sp,
                      fontWeight: FontWeight.w600,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
              SizedBox(width: 8.w),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Bahan & Frekuensi',
                      style: TextStyle(
                        fontFamily: 'PlusJakartaSans',
                        fontSize: 16.sp,
                        fontWeight: FontWeight.w600,
                        color: const Color(0xFF202020),
                      ),
                    ),
                    SizedBox(height: 4.h),
                    Text(
                      'Bahan wajib ada dalam rotasi menu mingguan',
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

          // Bahan Prioritas Section
          Text(
            'Bahan Prioritas',
            style: TextStyle(
              fontFamily: 'PlusJakartaSans',
              fontSize: 16.sp,
              fontWeight: FontWeight.w600,
              color: const Color(0xFF202020),
            ),
          ),
          SizedBox(height: 12.h),

          // Priority Ingredients List
          BlocBuilder<MedicalNoteFormCubit, MedicalNoteFormState>(
            builder: (context, state) {
              return Column(
                children: [
                  ...state.priorityIngredients.asMap().entries.map((entry) {
                    final index = entry.key;
                    final item = entry.value;
                    return Padding(
                      padding: EdgeInsets.only(bottom: 8.h),
                      child: _buildPriorityItemCard(
                        index: index + 1,
                        item: item,
                        onIncrement: () => context
                            .read<MedicalNoteFormCubit>()
                            .incrementPriorityIngredient(item.id),
                        onDecrement: () => context
                            .read<MedicalNoteFormCubit>()
                            .decrementPriorityIngredient(item.id),
                        onDelete: () => context
                            .read<MedicalNoteFormCubit>()
                            .removePriorityIngredient(item.id),
                      ),
                    );
                  }),
                ],
              );
            },
          ),

          // Add Priority Ingredient Button
          SizedBox(height: 8.h),
          _buildAddButton(
            label: 'Tambah Bahan Prioritas',
            onTap: () => _showAddPriorityIngredientBottomSheet(context),
          ),

          SizedBox(height: 24.h),

          // Cara Masak Prioritas Section
          Text(
            'Cara Masak Prioritas',
            style: TextStyle(
              fontFamily: 'PlusJakartaSans',
              fontSize: 16.sp,
              fontWeight: FontWeight.w600,
              color: const Color(0xFF202020),
            ),
          ),
          SizedBox(height: 12.h),

          // Priority Cooking Methods List
          BlocBuilder<MedicalNoteFormCubit, MedicalNoteFormState>(
            builder: (context, state) {
              return Column(
                children: [
                  ...state.priorityCookingMethods.asMap().entries.map((entry) {
                    final index = entry.key;
                    final item = entry.value;
                    return Padding(
                      padding: EdgeInsets.only(bottom: 8.h),
                      child: _buildPriorityItemCard(
                        index: index + 1,
                        item: item,
                        onIncrement: () => context
                            .read<MedicalNoteFormCubit>()
                            .incrementPriorityCookingMethod(item.id),
                        onDecrement: () => context
                            .read<MedicalNoteFormCubit>()
                            .decrementPriorityCookingMethod(item.id),
                        onDelete: () => context
                            .read<MedicalNoteFormCubit>()
                            .removePriorityCookingMethod(item.id),
                      ),
                    );
                  }),
                ],
              );
            },
          ),

          // Add Priority Cooking Method Button
          SizedBox(height: 8.h),
          _buildAddButton(
            label: 'Tambah Cara Masak Prioritas',
            onTap: () => _showAddPriorityCookingMethodBottomSheet(context),
          ),
        ],
      ),
    );
  }

  Widget _buildPriorityItemCard({
    required int index,
    required PriorityItemEntity item,
    required VoidCallback onIncrement,
    required VoidCallback onDecrement,
    required VoidCallback onDelete,
  }) {
    return Container(
      padding: EdgeInsets.all(12.w),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(color: const Color(0xFFE5E5E5)),
      ),
      child: Column(
        children: [
          Row(
            children: [
              Container(
                width: 24.w,
                height: 24.w,
                decoration: BoxDecoration(
                  color: const Color(0xFFF5F5F5),
                  shape: BoxShape.circle,
                ),
                child: Center(
                  child: Text(
                    index.toString(),
                    style: TextStyle(
                      fontFamily: 'PlusJakartaSans',
                      fontSize: 12.sp,
                      fontWeight: FontWeight.w600,
                      color: const Color(0xFF6A6A6A),
                    ),
                  ),
                ),
              ),
              SizedBox(width: 12.w),
              Expanded(
                child: Text(
                  item.name,
                  style: TextStyle(
                    fontFamily: 'PlusJakartaSans',
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w500,
                    color: const Color(0xFF202020),
                  ),
                ),
              ),
              GestureDetector(
                onTap: onDelete,
                child: Container(
                  width: 32.w,
                  height: 32.w,
                  decoration: BoxDecoration(
                    color: const Color(0xFFFEE2E2),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    Icons.delete_outline,
                    color: const Color(0xFFDC2626),
                    size: 16.sp,
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: 12.h),
          Row(
            children: [
              Flexible(
                child: Text(
                  'Maksimal dikonsumsi',
                  style: TextStyle(
                    fontFamily: 'PlusJakartaSans',
                    fontSize: 12.sp,
                    fontWeight: FontWeight.w400,
                    color: const Color(0xFF909090),
                  ),
                ),
              ),
              SizedBox(width: 8.w), // Add spacing instead of Spacer
              // Decrement button
              GestureDetector(
                onTap: onDecrement,
                child: Container(
                  width: 24.w,
                  height: 24.w,
                  decoration: BoxDecoration(
                    color: const Color(0xFFF5F5F5),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    Icons.remove,
                    size: 14.sp,
                    color: const Color(0xFF6A6A6A),
                  ),
                ),
              ),
              SizedBox(width: 12.w),
              // Quantity
              Text(
                item.quantity.toString(),
                style: TextStyle(
                  fontFamily: 'PlusJakartaSans',
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w600,
                  color: const Color(0xFF202020),
                ),
              ),
              SizedBox(width: 12.w),
              // Increment button
              GestureDetector(
                onTap: onIncrement,
                child: Container(
                  width: 24.w,
                  height: 24.w,
                  decoration: BoxDecoration(
                    color: const Color(0xFFCCEDD7),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    Icons.add,
                    size: 14.sp,
                    color: const Color(0xFF00A735),
                  ),
                ),
              ),
              SizedBox(width: 8.w),
              // Unit
              Flexible(
                child: Text(
                  "kali / minggu",
                  style: TextStyle(
                    fontFamily: 'PlusJakartaSans',
                    fontSize: 12.sp,
                    fontWeight: FontWeight.w400,
                    color: const Color(0xFF909090),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildAddButton({required String label, required VoidCallback onTap}) {
    return GestureDetector(
      onTap: onTap,
      child: DottedBorder(
        options: RoundedRectDottedBorderOptions(
          radius: Radius.circular(8.r),
          color: const Color(0xFF66C991),
          strokeWidth: 1.5,
          dashPattern: const [5, 3],
        ),
        child: Container(
          width: double.infinity,
          padding: EdgeInsets.symmetric(vertical: 12.h),
          decoration: BoxDecoration(
            color: const Color(0xFFCCEDD7),
            borderRadius: BorderRadius.circular(8.r),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.add, color: const Color(0xFF66C991), size: 20.sp),
              SizedBox(width: 8.w),
              Text(
                label,
                style: TextStyle(
                  fontFamily: 'PlusJakartaSans',
                  color: const Color(0xFF66C991),
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showAddPriorityIngredientBottomSheet(BuildContext context) {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => AddPriorityBottomSheet.ingredients(
        title: 'Pilih Bahan Prioritas',
        description: 'Pilih bahan yang dianjurkan dokter saat konsultasi',
        categories: _ingredientCategories,
        categoryItems: _ingredientItemsByCategory,
        initialCategory: _ingredientCategories.first,
        onCategoryChanged: (_) {},
        onAdd: context.read<MedicalNoteFormCubit>().addPriorityIngredient,
      ),
    );
  }

  void _showAddPriorityCookingMethodBottomSheet(BuildContext context) {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => AddPriorityBottomSheet.cookingMethods(
        title: 'Pilih Cara Masak Prioritas',
        description: 'Cara masak prioritas diterapkan pada sumber protein',
        cookingMethods: _cookingMethods,
        onAdd: context.read<MedicalNoteFormCubit>().addPriorityCookingMethod,
      ),
    );
  }
}
