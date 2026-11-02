import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';
import 'package:nusagizi/core/di/service_locator.dart';
import 'package:nusagizi/core/widgets/headers/header_basic.dart';
import 'package:nusagizi/core/utils/number_extension.dart';
import 'package:go_router/go_router.dart';
import 'package:nusagizi/features/mother/note/presentation/cubit/medical_note_detail_cubit.dart';
import 'package:nusagizi/features/mother/note/presentation/cubit/medical_note_detail_state.dart';
import 'package:nusagizi/router.dart';

class NoteDetailPage extends StatefulWidget {
  final String noteId;

  const NoteDetailPage({super.key, required this.noteId});

  @override
  State<NoteDetailPage> createState() => _NoteDetailPageState();
}

class _NoteDetailPageState extends State<NoteDetailPage> {
  final _cubit = sl<MedicalNoteDetailCubit>();

  @override
  void initState() {
    super.initState();
    _cubit.fetchMedicalNoteDetail(widget.noteId);
  }

  String _formatDate(DateTime date) {
    return DateFormat('d MMM yyyy', 'id_ID').format(date);
  }

  @override
  Widget build(BuildContext context) {
    final cardWidth = (1.sw - 40.w - 16.w) / 2;

    return BlocProvider.value(
      value: _cubit,
      child: BlocBuilder<MedicalNoteDetailCubit, MedicalNoteDetailState>(
        builder: (context, state) {
          if (state is MedicalNoteDetailSuccess) {
            final detail = state.detail;
            final now = DateTime.now();
            final isExpired = DateTime(
              now.year,
              now.month,
              now.day,
            ).isAfter(detail.periodEnd);
            final formattedEvaluationDate = _formatDate(detail.evaluationDate);
            final formattedProgramStartDate = _formatDate(detail.periodStart);
            final formattedProgramEndDate = _formatDate(detail.periodEnd);

            return Scaffold(
              backgroundColor: const Color(0xFFF9FAFB),
              appBar: HeaderBasic(
                backgroundColor: Colors.white,
                title: detail.childName,
                subtitle: '${detail.doctorName} • $formattedProgramStartDate',
                centerTitle: false,
                actions: [
                  Center(
                    child: Container(
                      margin: EdgeInsets.only(right: 16.w),
                      padding: EdgeInsets.symmetric(
                        horizontal: 8.w,
                        vertical: 4.h,
                      ),
                      decoration: BoxDecoration(
                        color: isExpired
                            ? Colors.grey.shade100
                            : const Color(0xFFE8F5E9),
                        borderRadius: BorderRadius.circular(12.r),
                      ),
                      child: Row(
                        children: [
                          Container(
                            width: 6.w,
                            height: 6.w,
                            decoration: BoxDecoration(
                              color: isExpired
                                  ? Colors.grey
                                  : const Color(0xFF00A735),
                              shape: BoxShape.circle,
                            ),
                          ),
                          SizedBox(width: 4.w),
                          Text(
                            isExpired ? 'Kadaluwarsa' : 'Aktif',
                            style: TextStyle(
                              fontFamily: 'PlusJakartaSans',
                              color: isExpired
                                  ? Colors.grey
                                  : const Color(0xFF00A735),
                              fontSize: 10.sp,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
              body: SafeArea(
                child: Column(
                  children: [
                    Expanded(
                      child: SingleChildScrollView(
                        padding: EdgeInsets.all(16.w),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // Banner Status
                            Container(
                              padding: EdgeInsets.symmetric(
                                horizontal: 20.w,
                                vertical: 16.h,
                              ),
                              decoration: BoxDecoration(
                                color: isExpired
                                    ? const Color(0xFFFFEBEE)
                                    : const Color(0xFFCCEDD7),
                                borderRadius: BorderRadius.circular(16.r),
                                border: Border.all(
                                  color: isExpired
                                      ? const Color(0xFFEF9A9A)
                                      : const Color(0xFF00A735),
                                  width: 0.5,
                                ),
                              ),
                              child: Row(
                                children: [
                                  Icon(
                                    isExpired
                                        ? Icons.cancel
                                        : Icons.check_circle,
                                    color: isExpired
                                        ? const Color(0xFFF44336)
                                        : const Color(0xFF00A735),
                                    size: 16.sp,
                                  ),
                                  SizedBox(width: 12.w),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          isExpired
                                              ? 'Catatan telah kedaluwarsa'
                                              : 'Catatan masih berlaku',
                                          style: TextStyle(
                                            fontFamily: 'PlusJakartaSans',
                                            color: isExpired
                                                ? const Color(0xFFF44336)
                                                : const Color(0xFF00A735),
                                            fontWeight: FontWeight.w600,
                                            fontSize: 14.sp,
                                          ),
                                        ),
                                        SizedBox(height: 2.h),
                                        Text(
                                          'Berlaku hingga $formattedProgramEndDate.',
                                          style: TextStyle(
                                            fontFamily: 'PlusJakartaSans',
                                            color: isExpired
                                                ? const Color(0xFFE53935)
                                                : const Color(0xFF00A735),
                                            fontWeight: FontWeight.w400,
                                            fontSize: 12.sp,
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

                            // Target Gizi Harian
                            _buildCardSection(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'Target Gizi Harian',
                                    style: TextStyle(
                                      fontFamily: 'PlusJakartaSans',
                                      color: const Color(0xFF202020),
                                      fontSize: 14.sp,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                  SizedBox(height: 16.h),

                                  // Durasi Program & Tekstur Makanan
                                  Column(
                                    children: [
                                      _buildInfoRow(
                                        label: 'Durasi Program',
                                        value:
                                            '$formattedProgramStartDate - $formattedProgramEndDate',
                                      ),
                                      if (detail.textures.isNotEmpty) ...[
                                        Divider(
                                          color: Colors.grey.shade200,
                                          height: 16.h,
                                        ),
                                        _buildInfoRow(
                                          label: 'Tekstur Makanan',
                                          value: detail.textures.join(', '),
                                        ),
                                      ],
                                      Divider(
                                        color: Colors.grey.shade200,
                                        height: 16.h,
                                      ),
                                    ],
                                  ),
                                  SizedBox(height: 16.h),

                                  // Grid Nutrisi
                                  if (detail.dailyNutritionTargets.isNotEmpty)
                                    GridView.builder(
                                      shrinkWrap: true,
                                      physics:
                                          const NeverScrollableScrollPhysics(),
                                      gridDelegate:
                                          SliverGridDelegateWithFixedCrossAxisCount(
                                            crossAxisCount: 2,
                                            crossAxisSpacing: 16.w,
                                            mainAxisSpacing: 16.w,
                                            childAspectRatio:
                                                (cardWidth - 32.w) / 120.h,
                                          ),
                                      itemCount:
                                          detail.dailyNutritionTargets.length,
                                      itemBuilder: (context, index) {
                                        final n =
                                            detail.dailyNutritionTargets[index];
                                        final info = _getNutrientInfo(
                                          n.nutrient,
                                        );
                                        return _buildNutritionCard(
                                          icon: info.icon,
                                          iconColor: info.color,
                                          iconBgColor: info.bgColor,
                                          label: info.label,
                                          value: n.quantity.toMacroFormat(),
                                          unit: info.unit,
                                        );
                                      },
                                    ),
                                ],
                              ),
                            ),
                            SizedBox(height: 16.h),

                            // Bahan & Metode Memasak Prioritas
                            if ((detail.priorityIngredients?.isNotEmpty ??
                                    false) ||
                                (detail.priorityCookingMethods?.isNotEmpty ??
                                    false)) ...[
                              _buildCardSection(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    // Bahan Prioritas
                                    if (detail
                                            .priorityIngredients
                                            ?.isNotEmpty ??
                                        false) ...[
                                      Text(
                                        'Bahan & Frekuensi',
                                        style: TextStyle(
                                          fontFamily: 'PlusJakartaSans',
                                          color: const Color(0xFF202020),
                                          fontSize: 14.sp,
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                      SizedBox(height: 16.h),
                                      ...detail.priorityIngredients!.map(
                                        (ingredient) => Padding(
                                          padding: EdgeInsets.only(bottom: 8.h),
                                          child: _buildFoodIngredientItem(
                                            ingredient.name,
                                            ingredient.frequency,
                                          ),
                                        ),
                                      ),
                                    ],

                                    // Metode Memasak Prioritas
                                    if (detail
                                            .priorityCookingMethods
                                            ?.isNotEmpty ??
                                        false) ...[
                                      ...detail.priorityCookingMethods!.map(
                                        (method) => Padding(
                                          padding: EdgeInsets.only(bottom: 8.h),
                                          child: _buildFoodIngredientItem(
                                            method.name,
                                            method.frequency,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ],
                                ),
                              ),
                              SizedBox(height: 16.h),
                            ],

                            // Pantangan
                            if ((detail.prohibitions?.isNotEmpty ?? false) ||
                                (detail.spices?.isNotEmpty ?? false) ||
                                (detail.cookingMethods?.isNotEmpty ??
                                    false)) ...[
                              _buildCardSection(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      'Pantangan',
                                      style: TextStyle(
                                        fontFamily: 'PlusJakartaSans',
                                        color: const Color(0xFF202020),
                                        fontSize: 14.sp,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                    SizedBox(height: 12.h),

                                    // Pantangan
                                    if (detail.prohibitions?.isNotEmpty ??
                                        false) ...[
                                      _buildRestrictionLabel(
                                        'Pantangan,',
                                        'hindari makanan berikut',
                                        const Color(0xFFDA2B1E),
                                      ),
                                      SizedBox(height: 8.h),
                                      Wrap(
                                        spacing: 8.w,
                                        runSpacing: 8.h,
                                        children: detail.prohibitions!
                                            .map(
                                              (item) => _buildChip(
                                                Icons.cancel,
                                                item,
                                                const Color(0xFFDA2B1E),
                                                const Color(0xFFFFE6ED),
                                              ),
                                            )
                                            .toList(),
                                      ),
                                      SizedBox(height: 16.h),
                                    ],

                                    // Bumbu
                                    if (detail.spices?.isNotEmpty ?? false) ...[
                                      _buildRestrictionLabel(
                                        'Bumbu,',
                                        'hindari bumbu ini',
                                        const Color(0xFFF97316),
                                      ),
                                      SizedBox(height: 8.h),
                                      Wrap(
                                        spacing: 8.w,
                                        runSpacing: 8.h,
                                        children: detail.spices!
                                            .map(
                                              (item) => _buildChip(
                                                Icons.cancel,
                                                item,
                                                const Color(0xFFF97316),
                                                const Color(0xFFFED7AA),
                                              ),
                                            )
                                            .toList(),
                                      ),
                                      SizedBox(height: 16.h),
                                    ],

                                    // Cara Masak
                                    if (detail.cookingMethods?.isNotEmpty ??
                                        false) ...[
                                      _buildRestrictionLabel(
                                        'Cara Masak,',
                                        'hindari cara masak berikut',
                                        const Color(0xFFFFC53C),
                                      ),
                                      SizedBox(height: 8.h),
                                      Wrap(
                                        spacing: 8.w,
                                        runSpacing: 8.h,
                                        children: detail.cookingMethods!
                                            .map(
                                              (method) => _buildChip(
                                                Icons.warning_amber_rounded,
                                                method,
                                                const Color(0xFFFFC53C),
                                                const Color(
                                                  0xFFFFC53C,
                                                ).withValues(alpha: 0.2),
                                              ),
                                            )
                                            .toList(),
                                      ),
                                    ],
                                  ],
                                ),
                              ),
                              SizedBox(height: 16.h),
                            ],

                            // Pengaturan Klinis & Evaluasi
                            if ((detail.sugarLimit?.isNotEmpty ?? false) ||
                                (detail.saltLimit?.isNotEmpty ?? false) ||
                                (detail.fluidLimit ?? 0) > 0 ||
                                detail.interventionGoal.isNotEmpty) ...[
                              _buildCardSection(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      'Pengaturan Klinis & Evaluasi',
                                      style: TextStyle(
                                        fontFamily: 'PlusJakartaSans',
                                        color: const Color(0xFF202020),
                                        fontSize: 14.sp,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                    SizedBox(height: 16.h),

                                    // Batas gula
                                    if (detail.sugarLimit?.isNotEmpty ??
                                        false) ...[
                                      _buildInfoRow(
                                        label: 'Batas gula',
                                        value: detail.sugarLimit!,
                                      ),
                                      Divider(
                                        color: Colors.grey.shade200,
                                        height: 16.h,
                                      ),
                                    ],

                                    // Batas garam
                                    if (detail.saltLimit?.isNotEmpty ??
                                        false) ...[
                                      _buildInfoRow(
                                        label: 'Batas garam',
                                        value: detail.saltLimit!,
                                      ),
                                      Divider(
                                        color: Colors.grey.shade200,
                                        height: 16.h,
                                      ),
                                    ],

                                    // Batas cairan
                                    if ((detail.fluidLimit ?? 0) > 0) ...[
                                      _buildInfoRow(
                                        label: 'Batas cairan',
                                        value:
                                            '${detail.fluidLimit ?? 0} ml/hari',
                                      ),
                                      Divider(
                                        color: Colors.grey.shade200,
                                        height: 16.h,
                                      ),
                                    ],

                                    // Tujuan intervensi
                                    if (detail.interventionGoal.isNotEmpty) ...[
                                      _buildInfoRow(
                                        label: 'Tujuan intervensi',
                                        value: detail.interventionGoal,
                                      ),
                                      Divider(
                                        color: Colors.grey.shade200,
                                        height: 16.h,
                                      ),
                                    ],

                                    // Jadwal cek ulang
                                    _buildInfoRow(
                                      label: 'Jadwal cek ulang',
                                      value: formattedEvaluationDate,
                                    ),
                                  ],
                                ),
                              ),
                              SizedBox(height: 16.h),
                            ],

                            // Target saat evaluasi (kotak hijau terpisah)
                            if (detail.evaluationTarget.isNotEmpty) ...[
                              Container(
                                width: double.infinity,
                                padding: EdgeInsets.all(16.w),
                                decoration: BoxDecoration(
                                  color: const Color(0xFFE8F5E9),
                                  borderRadius: BorderRadius.circular(16.r),
                                ),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      'Target saat evaluasi',
                                      style: TextStyle(
                                        fontFamily: 'PlusJakartaSans',
                                        color: const Color(0xFF00A735),
                                        fontSize: 12.sp,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                    SizedBox(height: 4.h),
                                    Text(
                                      detail.evaluationTarget,
                                      style: TextStyle(
                                        fontFamily: 'PlusJakartaSans',
                                        color: const Color(0xFF202020),
                                        fontSize: 12.sp,
                                        fontWeight: FontWeight.w400,
                                        height: 1.5,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              SizedBox(height: 16.h),
                            ],

                            // Disclaimer
                            if (isExpired) ...[
                              Padding(
                                padding: EdgeInsets.symmetric(horizontal: 16.w),
                                child: Text(
                                  'Catatan konsultasi ini hanya dapat dilihat. Untuk mengubah isinya, lakukan pembaruan saat sesi konsultasi berikutnya.',
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                    fontFamily: 'PlusJakartaSans',
                                    color: Colors.black54,
                                    fontSize: 12.sp,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ),
                              SizedBox(height: 24.h),
                            ],
                          ],
                        ),
                      ),
                    ),
                    if (!isExpired)
                      Container(
                        width: double.infinity,
                        padding: EdgeInsets.fromLTRB(20.w, 16.h, 20.w, 24.h),
                        decoration: const BoxDecoration(color: Colors.white),
                        child: SizedBox(
                          width: double.infinity,
                          height: 50,
                          child: OutlinedButton(
                            onPressed: () => context.goNamed(
                              AppRoutes.noteAddOrEdit.name,
                              extra: detail,
                            ),
                            style: OutlinedButton.styleFrom(
                              side: const BorderSide(color: Color(0xFF00A735)),
                              foregroundColor: const Color(0xFF00A735),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(14.r),
                              ),
                              elevation: 0,
                            ),
                            child: Text(
                              "Ubah Catatan",
                              style: TextStyle(
                                fontFamily: 'PlusJakartaSans',
                                fontWeight: FontWeight.w500,
                                fontSize: 15.sp,
                              ),
                            ),
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            );
          }

          // State Error
          if (state is MedicalNoteDetailError) {
            return Scaffold(
              backgroundColor: const Color(0xFFF9FAFB),
              appBar: const HeaderBasic(
                backgroundColor: Colors.white,
                title: 'Gagal Memuat',
                subtitle: '',
                centerTitle: false,
              ),
              body: Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.error_outline,
                      size: 48.sp,
                      color: Colors.red.shade300,
                    ),
                    SizedBox(height: 16.h),
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 32.w),
                      child: Text(
                        state.message,
                        style: TextStyle(
                          fontFamily: 'PlusJakartaSans',
                          color: Colors.red.shade400,
                          fontSize: 14.sp,
                          fontWeight: FontWeight.w400,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ),
                    SizedBox(height: 16.h),
                    OutlinedButton.icon(
                      onPressed: () =>
                          _cubit.fetchMedicalNoteDetail(widget.noteId),
                      icon: Icon(
                        Icons.refresh,
                        size: 18.sp,
                        color: const Color(0xFF00A735),
                      ),
                      label: Text(
                        "Coba Lagi",
                        style: TextStyle(
                          fontFamily: 'PlusJakartaSans',
                          color: const Color(0xFF00A735),
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      style: OutlinedButton.styleFrom(
                        side: const BorderSide(color: Color(0xFF00A735)),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12.r),
                        ),
                        padding: EdgeInsets.symmetric(
                          horizontal: 24.w,
                          vertical: 12.h,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            );
          }

          return Scaffold(
            backgroundColor: const Color(0xFFF9FAFB),
            appBar: AppBar(
              backgroundColor: Colors.transparent,
              elevation: 0,
              leading: IconButton(
                icon: const Icon(Icons.arrow_back, color: Colors.black87),
                onPressed: () => context.pop(),
              ),
            ),
            body: const Center(
              child: CircularProgressIndicator(color: Color(0xFF00A735)),
            ),
          );
        },
      ),
    );
  }

  Widget _buildCardSection({required Widget child}) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(20.w),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16.r),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.02),
            blurRadius: 5,
            offset: const Offset(0, 0),
          ),
        ],
      ),
      child: child,
    );
  }

  Widget _buildInfoRow({required String label, required String value}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: TextStyle(
            fontFamily: 'PlusJakartaSans',
            color: const Color(0xFF6A6A6A),
            fontSize: 12.sp,
            fontWeight: FontWeight.w400,
            height: 1.5,
          ),
        ),
        Flexible(
          child: Text(
            value,
            textAlign: TextAlign.right,
            style: TextStyle(
              fontFamily: 'PlusJakartaSans',
              color: const Color(0xFF202020),
              fontSize: 12.sp,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildNutritionCard({
    required IconData icon,
    required Color iconColor,
    required Color iconBgColor,
    required String label,
    required String value,
    required String unit,
  }) {
    return Container(
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(
          color: const Color(0xFFD2D2D2).withValues(alpha: 0.2),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: EdgeInsets.all(11.w),
            decoration: BoxDecoration(
              color: iconBgColor,
              shape: BoxShape.circle,
            ),
            child: Icon(icon, color: iconColor, size: 16.sp),
          ),
          SizedBox(height: 12.h),
          Text(
            label,
            style: TextStyle(
              fontFamily: 'PlusJakartaSans',
              color: const Color(0xFF6A6A6A),
              fontSize: 14.sp,
              fontWeight: FontWeight.w500,
            ),
          ),
          SizedBox(height: 4.h),
          Row(
            crossAxisAlignment: CrossAxisAlignment.baseline,
            textBaseline: TextBaseline.alphabetic,
            children: [
              Text(
                value,
                style: TextStyle(
                  fontFamily: 'PlusJakartaSans',
                  color: const Color(0xFF202020),
                  fontSize: 16.sp,
                  fontWeight: FontWeight.w600,
                ),
              ),
              SizedBox(width: 4.w),
              Text(
                unit,
                style: TextStyle(
                  fontFamily: 'PlusJakartaSans',
                  color: const Color(0xFF6A6A6A),
                  fontSize: 12.sp,
                  fontWeight: FontWeight.w400,
                  height: 1.5,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildFoodIngredientItem(String name, String frequency) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(10.w),
      decoration: BoxDecoration(
        color: const Color(0xFFE3F3E8),
        borderRadius: BorderRadius.circular(12.r),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            name,
            style: TextStyle(
              fontFamily: 'PlusJakartaSans',
              color: const Color(0xFF909090),
              fontSize: 12.sp,
              fontWeight: FontWeight.w500,
            ),
          ),
          Text(
            '$frequency x/minggu',
            style: TextStyle(
              fontFamily: 'PlusJakartaSans',
              color: const Color(0xFF00A735),
              fontSize: 12.sp,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildRestrictionLabel(String label, String description, Color color) {
    return Row(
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
        SizedBox(width: 2.w),
        Text(
          description,
          style: TextStyle(
            fontFamily: 'PlusJakartaSans',
            color: color,
            fontSize: 12.sp,
            fontWeight: FontWeight.w400,
            height: 1.5,
          ),
        ),
      ],
    );
  }

  Widget _buildChip(IconData icon, String label, Color color, Color bgColor) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 6.h),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(100.r),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: color, size: 10.sp),
          SizedBox(width: 4.w),
          Text(
            label,
            style: TextStyle(
              fontFamily: 'PlusJakartaSans',
              color: color,
              fontSize: 12.sp,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  ({IconData icon, Color color, Color bgColor, String label, String unit})
  _getNutrientInfo(String nutrient) => switch (nutrient.toLowerCase()) {
    'calorie' => (
      icon: Icons.local_fire_department,
      color: const Color(0xFFDA2B1E),
      bgColor: const Color(0xFFFFE6ED),
      label: 'Kalori',
      unit: 'kcal/hari',
    ),
    'protein' => (
      icon: Icons.set_meal_outlined,
      color: const Color(0xFFF97316),
      bgColor: const Color(0xFFFED7AA),
      label: 'Protein',
      unit: 'g/hari',
    ),
    'fat' => (
      icon: Icons.water_drop,
      color: const Color(0xFF00A735),
      bgColor: const Color(0xFFE3F3E8),
      label: 'Lemak',
      unit: 'g/hari',
    ),
    'carbohydrate' => (
      icon: Icons.grain,
      color: const Color(0xFF0A76EC),
      bgColor: const Color(0xFF0A76EC).withValues(alpha: 0.1),
      label: 'Karbohidrat',
      unit: 'g/hari',
    ),
    _ => (
      icon: Icons.grain,
      color: Colors.grey,
      bgColor: Colors.grey.shade100,
      label: nutrient,
      unit: 'g/hari',
    ),
  };
}
