import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nusagizi/core/widgets/headers/header_basic.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:nusagizi/core/di/service_locator.dart';
import 'package:nusagizi/features/mother/home/domain/entities/child_header_entity.dart';
import 'package:nusagizi/features/mother/home/presentation/cubit/children_cache_cubit.dart';
import 'package:nusagizi/features/mother/note/data/models/medical_note_request_model.dart';
import 'package:nusagizi/features/mother/note/domain/entities/food_ingredient_entity.dart';
import 'package:nusagizi/features/mother/note/domain/entities/medical_note_detail_entity.dart';
import 'package:nusagizi/features/mother/note/domain/entities/priority_item_entity.dart';
import 'package:nusagizi/features/mother/note/presentation/cubit/add_edit_note_cubit.dart';
import 'package:nusagizi/features/mother/note/presentation/cubit/add_edit_note_state.dart';
import 'package:nusagizi/features/mother/note/presentation/cubit/medical_notes_form_cubit.dart';
import 'package:nusagizi/features/mother/note/presentation/widgets/section1_child_profile.dart';
import 'package:nusagizi/features/mother/note/presentation/widgets/section2_basic_targets.dart';
import 'package:nusagizi/features/mother/note/presentation/widgets/section3_ingredients.dart';
import 'package:nusagizi/features/mother/note/presentation/widgets/section4_restrictions.dart';
import 'package:nusagizi/features/mother/note/presentation/widgets/section5_clinical_settings.dart';

class AddOrEditNotePage extends StatefulWidget {
  final MedicalNoteDetailEntity? noteToEdit;

  const AddOrEditNotePage({super.key, this.noteToEdit});

  @override
  State<AddOrEditNotePage> createState() => _AddOrEditNotePageState();
}

class _AddOrEditNotePageState extends State<AddOrEditNotePage> {
  late final MedicalNoteFormCubit _formCubit;
  ChildHeaderEntity? _selectedChild;
  List<ChildHeaderEntity> _children = [];

  @override
  void initState() {
    super.initState();
    _formCubit = MedicalNoteFormCubit();
    _loadChildren();
    if (widget.noteToEdit != null) {
      _prefillData(widget.noteToEdit!);
    }
  }

  @override
  void dispose() {
    _formCubit.close();
    super.dispose();
  }

  void _loadChildren() {
    final cacheState = sl<ChildrenCacheCubit>().state;
    _children = cacheState;
    if (widget.noteToEdit != null) {
      // Edit mode: find child by name to preselect in the dropdown
      try {
        _selectedChild = _children.firstWhere(
          (c) =>
              c.name.toLowerCase() ==
              widget.noteToEdit!.childName.toLowerCase(),
        );
      } catch (_) {}
    } else {
      // Add mode: preselect the first child in the dropdown by default
      if (_children.isNotEmpty) {
        _selectedChild = _children.first;
      }
    }

    if (_selectedChild != null) {
      _formCubit.selectChild(_selectedChild!);
    }
  }

  void _prefillData(MedicalNoteDetailEntity note) {
    double calories = 0.0;
    double protein = 0.0;
    double fat = 0.0;
    double carbs = 0.0;

    for (final target in note.dailyNutritionTargets) {
      final value = target.quantity.toDouble();
      switch (target.nutrient.trim()) {
        case 'calorie':
          calories = value;
          break;
        case 'protein':
          protein = value;
          break;
        case 'fat':
          fat = value;
          break;
        case 'carbohydrate':
          carbs = value;
          break;
      }
    }

    PriorityItemEntity toPriorityItem(FoodIngredientEntity item) =>
        PriorityItemEntity(
          id: item.id,
          name: item.name,
          quantity: int.tryParse(item.frequency) ?? 0,
        );

    _formCubit.prefillData(
      selectedChild: _selectedChild,
      doctorName: note.doctorName,
      strNumber: note.strNumber,
      periodStart: note.periodStart,
      periodEnd: note.periodEnd,
      calories: calories,
      protein: protein,
      fat: fat,
      carbs: carbs,
      textures: note.textures,
      priorityIngredients:
          note.priorityIngredients?.map(toPriorityItem).toList() ?? [],
      priorityCookingMethods:
          note.priorityCookingMethods?.map(toPriorityItem).toList() ?? [],
      prohibitions: note.prohibitions,
      spices: note.spices,
      cookingMethods: note.cookingMethods,
      sugarLimit: note.sugarLimit,
      saltLimit: note.saltLimit,
      fluidLimit: note.fluidLimit,
      interventionGoal: note.interventionGoal,
      evaluationDate: note.evaluationDate,
      evaluationTarget: note.evaluationTarget,
    );
  }

  void _submitForm(BuildContext ctx) {
    final formState = _formCubit.state;

    // Validation
    if (formState.selectedChild == null) {
      ScaffoldMessenger.of(ctx).showSnackBar(
        const SnackBar(
          content: Text('Pilih Anak wajib diisi'),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }
    if (formState.doctorName.trim().isEmpty) {
      ScaffoldMessenger.of(ctx).showSnackBar(
        const SnackBar(
          content: Text('Nama Dokter wajib diisi'),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }
    if (formState.strNumber.trim().isEmpty) {
      ScaffoldMessenger.of(ctx).showSnackBar(
        const SnackBar(
          content: Text('Nomor STR wajib diisi'),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }
    if (formState.periodStart == null) {
      ScaffoldMessenger.of(ctx).showSnackBar(
        const SnackBar(
          content: Text('Tanggal Mulai wajib diisi'),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }
    if (formState.periodEnd == null) {
      ScaffoldMessenger.of(ctx).showSnackBar(
        const SnackBar(
          content: Text('Tanggal Selesai wajib diisi'),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }
    if (formState.textures.isEmpty) {
      ScaffoldMessenger.of(ctx).showSnackBar(
        const SnackBar(
          content: Text('Tekstur makanan wajib diisi (minimal 1)'),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }
    if (formState.interventionGoal.trim().isEmpty) {
      ScaffoldMessenger.of(ctx).showSnackBar(
        const SnackBar(
          content: Text('Tujuan Intervensi wajib diisi'),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }
    if (formState.evaluationDate == null) {
      ScaffoldMessenger.of(ctx).showSnackBar(
        const SnackBar(
          content: Text('Tanggal Evaluasi wajib diisi'),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }
    if (formState.evaluationTarget.trim().isEmpty) {
      ScaffoldMessenger.of(ctx).showSnackBar(
        const SnackBar(
          content: Text('Target Evaluasi wajib diisi'),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    // Construct payload
    final payload = MedicalNoteRequestModel(
      childId: formState.selectedChild!.id,
      doctorName: formState.doctorName.trim(),
      strNumber: formState.strNumber.trim(),
      periodStart: DateFormat('dd-MM-yyyy').format(formState.periodStart!),
      periodEnd: DateFormat('dd-MM-yyyy').format(formState.periodEnd!),
      textures: formState.textures,
      interventionGoal: formState.interventionGoal,
      evaluationDate: DateFormat(
        'dd-MM-yyyy',
      ).format(formState.evaluationDate!),
      evaluationTarget: formState.evaluationTarget.trim(),
      dailyNutritionTargets: [
        {'nutrient': 'calorie', 'quantity': formState.calories},
        {'nutrient': 'protein', 'quantity': formState.protein},
        {'nutrient': 'fat', 'quantity': formState.fat},
        {'nutrient': 'carbohydrate', 'quantity': formState.carbs},
      ],
      priorityIngredients: formState.priorityIngredients.isNotEmpty
          ? formState.priorityIngredients
                .map(
                  (item) => {'item_name': item.name, 'quantity': item.quantity},
                )
                .toList()
          : null,
      priorityCookingMethods: formState.priorityCookingMethods.isNotEmpty
          ? formState.priorityCookingMethods
                .map(
                  (item) => {'item_name': item.name, 'quantity': item.quantity},
                )
                .toList()
          : null,
      prohibitions: formState.prohibitions.isNotEmpty
          ? formState.prohibitions
          : null,
      spices: formState.spices.isNotEmpty ? formState.spices : null,
      cookingMethods: formState.cookingMethods.isNotEmpty
          ? formState.cookingMethods
          : null,
      sugarLimit: formState.sugarLimit,
      saltLimit: formState.saltLimit,
      fluidLimit: formState.fluidLimit,
    );

    // Submit
    if (widget.noteToEdit != null) {
      ctx.read<AddEditMedicalNoteCubit>().editMedicalNote(
        widget.noteToEdit!.id,
        payload,
      );
    } else {
      ctx.read<AddEditMedicalNoteCubit>().addMedicalNote(payload);
    }
  }

  void _showChildPicker() {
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
                  'Pilih Anak',
                  style: TextStyle(
                    fontFamily: 'PlusJakartaSans',
                    fontWeight: FontWeight.w600,
                    fontSize: 14.sp,
                    color: Colors.black87,
                  ),
                ),
              ),
              SizedBox(height: 16.h),
              ..._children.map((child) {
                final isLast = child == _children.last;
                return Column(
                  children: [
                    InkWell(
                      onTap: () {
                        setState(() {
                          _selectedChild = child;
                        });
                        _formCubit.selectChild(child);
                        context.pop();
                      },
                      child: Container(
                        width: double.infinity,
                        padding: EdgeInsets.symmetric(
                          horizontal: 20.w,
                          vertical: 16.h,
                        ),
                        child: Text(
                          child.name,
                          style: TextStyle(
                            fontFamily: 'PlusJakartaSans',
                            fontSize: 14.sp,
                            color: Colors.black87,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    ),
                    if (!isLast)
                      const Divider(
                        height: 1,
                        thickness: 1,
                        color: Color(0xFFF0F0F0),
                        indent: 20,
                      ),
                  ],
                );
              }),
            ],
          ),
        );
      },
    );
  }

  void _showSuccessDialog() async {
    bool isDialogClosed = false;

    showGeneralDialog(
      context: context,
      barrierDismissible: true,
      barrierLabel: 'Dismiss',
      barrierColor: Colors.black54,
      transitionDuration: const Duration(milliseconds: 500),
      pageBuilder: (context, animation, secondaryAnimation) {
        return Center(
          child: Material(
            color: Colors.transparent,
            child: Container(
              margin: EdgeInsets.symmetric(horizontal: 24.w),
              padding: EdgeInsets.fromLTRB(24.w, 40.h, 24.w, 40.h),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(24.r),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    width: 120.w,
                    height: 120.w,
                    decoration: BoxDecoration(
                      color: const Color(0xFF00A735).withValues(alpha: 0.1),
                      shape: BoxShape.circle,
                    ),
                    child: Center(
                      child: Container(
                        width: 80.w,
                        height: 80.w,
                        decoration: const BoxDecoration(
                          color: Color(0xFF00A735),
                          shape: BoxShape.circle,
                        ),
                        child: Icon(
                          Icons.check,
                          color: Colors.white,
                          size: 48.sp,
                          weight: 700,
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: 32.h),
                  Text(
                    'Catatan Berhasil Disimpan 🎉',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontFamily: 'PlusJakartaSans',
                      fontSize: 22.sp,
                      fontWeight: FontWeight.w700,
                      color: const Color(0xFF00A735),
                    ),
                  ),
                  SizedBox(height: 16.h),
                  Text(
                    'Hasil konsultasi telah tersimpan dan akan\nmenjadi acuan rekomendasi menu anak',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontFamily: 'PlusJakartaSans',
                      fontSize: 14.sp,
                      color: Colors.grey.shade600,
                      height: 1.5,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
      transitionBuilder: (context, animation, secondaryAnimation, child) {
        return SlideTransition(
          position: Tween<Offset>(begin: const Offset(0, 1), end: Offset.zero)
              .animate(
                CurvedAnimation(
                  parent: animation,
                  curve: Curves.easeOutCubic,
                  reverseCurve: Curves.easeInCubic,
                ),
              ),
          child: child,
        );
      },
    ).then((_) {
      isDialogClosed = true;
      if (mounted) {
        context.pop();
      }
    });

    await Future.delayed(const Duration(milliseconds: 2500));
    if (mounted && !isDialogClosed) {
      Navigator.of(context, rootNavigator: true).pop();
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: _formCubit,
      child: BlocConsumer<AddEditMedicalNoteCubit, AddEditMedicalNoteState>(
        listener: (context, state) {
          if (state is AddEditMedicalNoteError) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(state.message),
                backgroundColor: Colors.red,
              ),
            );
          } else if (state is AddEditMedicalNoteSuccess) {
            _showSuccessDialog();
          }
        },
        builder: (context, state) {
          final isLoading = state is AddEditMedicalNoteLoading;

          return Stack(
            children: [
              Scaffold(
                backgroundColor: const Color(0xFFFAFAFA),
                appBar: const HeaderBasic(
                  backgroundColor: Colors.white,
                  title: 'Tambah Catatan',
                ),
                body: SafeArea(
                  child: Column(
                    children: [
                      Expanded(
                        child: SingleChildScrollView(
                          padding: EdgeInsets.all(22.w),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Section1ChildProfile(
                                selectedChild: _selectedChild,
                                onChildPickerTap: _showChildPicker,
                              ),
                              SizedBox(height: 16.h),
                              const Section2BasicTargets(),
                              SizedBox(height: 16.h),
                              const Section3Ingredients(),
                              SizedBox(height: 16.h),
                              const Section4Restrictions(),
                              SizedBox(height: 16.h),
                              const Section5ClinicalSettings(),
                            ],
                          ),
                        ),
                      ),
                      _buildBottomActionBar(isLoading),
                    ],
                  ),
                ),
              ),
              if (isLoading)
                Positioned.fill(
                  child: Container(
                    color: Colors.black.withValues(alpha: 0.1),
                    child: const Center(
                      child: CircularProgressIndicator(
                        color: Color(0xFF00A735),
                      ),
                    ),
                  ),
                ),
            ],
          );
        },
      ),
    );
  }

  Widget _buildBottomActionBar(bool isLoading) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.fromLTRB(22.w, 16.h, 22.w, 40.h),
      decoration: const BoxDecoration(color: Color(0xFFFFFFFA)),
      child: SizedBox(
        width: double.infinity,
        height: 48,
        child: ElevatedButton(
          onPressed: isLoading ? null : () => _submitForm(context),
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFF00A735),
            foregroundColor: Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8.r),
            ),
            elevation: 0,
          ),
          child: isLoading
              ? const SizedBox(
                  width: 24,
                  height: 24,
                  child: CircularProgressIndicator(
                    color: Colors.white,
                    strokeWidth: 2,
                  ),
                )
              : Text(
                  "Simpan Catatan",
                  style: TextStyle(
                    fontFamily: 'PlusJakartaSans',
                    fontWeight: FontWeight.w500,
                    fontSize: 14.sp,
                  ),
                ),
        ),
      ),
    );
  }
}
