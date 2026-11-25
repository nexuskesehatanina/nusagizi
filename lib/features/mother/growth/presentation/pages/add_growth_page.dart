import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:nusagizi/core/widgets/headers/header_basic.dart';
import 'package:nusagizi/core/widgets/calendar/custom_date_picker_field.dart';
import 'package:nusagizi/core/di/service_locator.dart';
import 'package:nusagizi/features/mother/growth/data/models/add_growth_report_model.dart';
import 'package:nusagizi/features/mother/growth/presentation/cubit/add_growth_report_cubit.dart';
import 'package:nusagizi/features/mother/growth/presentation/cubit/add_growth_report_state.dart';

class AddGrowthPage extends StatefulWidget {
  final String childId;
  const AddGrowthPage({super.key, required this.childId});

  @override
  State<AddGrowthPage> createState() => _AddGrowthPageState();
}

class _AddGrowthPageState extends State<AddGrowthPage> {
  DateTime? _selectedDate;
  final TextEditingController _weightController = TextEditingController();
  final TextEditingController _heightController = TextEditingController();
  final TextEditingController _headCircumController = TextEditingController();

  @override
  void dispose() {
    _weightController.dispose();
    _heightController.dispose();
    _headCircumController.dispose();
    super.dispose();
  }

  void _submitData(BuildContext context) {
    if (_selectedDate == null) {
      _showErrorSnackbar(context, 'Tanggal pengukuran wajib diisi');
      return;
    }

    final weightText = _weightController.text.trim();
    final heightText = _heightController.text.trim();
    final headCircumText = _headCircumController.text.trim();

    if (weightText.isEmpty) {
      _showErrorSnackbar(context, 'Berat badan harus diisi');
      return;
    }
    final weight = double.tryParse(weightText);
    if (weight == null || weight <= 0) {
      _showErrorSnackbar(context, 'Berat badan harus lebih besar dari 0');
      return;
    }

    if (heightText.isEmpty) {
      _showErrorSnackbar(context, 'Tinggi badan harus diisi');
      return;
    }
    final height = double.tryParse(heightText);
    if (height == null || height <= 0) {
      _showErrorSnackbar(context, 'Tinggi badan harus lebih besar dari 0');
      return;
    }

    if (headCircumText.isEmpty) {
      _showErrorSnackbar(context, 'Lingkar kepala harus diisi');
      return;
    }
    final headCircum = double.tryParse(headCircumText);
    if (headCircum == null || headCircum <= 0) {
      _showErrorSnackbar(context, 'Lingkar kepala harus lebih besar dari 0');
      return;
    }

    context.read<AddGrowthReportCubit>().submitReport(
      AddGrowthReportModel(
        childId: widget.childId,
        measuredAt: _selectedDate!,
        weightKg: weight,
        heightCm: height,
        headCircumferenceCm: headCircum,
      ),
    );
  }

  void _showErrorSnackbar(BuildContext context, String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message), backgroundColor: Colors.red),
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => sl<AddGrowthReportCubit>(),
      child: Builder(
        builder: (context) {
          return Scaffold(
            backgroundColor: const Color(0xFFFCFCFC),
            appBar: const HeaderBasic(
              backgroundColor: Color(0xFFFCFCFC),
              title: 'Tambah Data Pertumbuhan',
            ),
            body: SafeArea(
              child: Padding(
                padding: EdgeInsets.all(20.0.w),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Expanded(
                      child: SingleChildScrollView(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            _buildInputLabel('Tanggal Pertumbuhan'),
                            CustomDatePickerField(
                              hint: 'Pilih Tanggal',
                              initialDate: _selectedDate,
                              onDateSelected: (date) {
                                setState(() {
                                  _selectedDate = date;
                                });
                              },
                            ),
                            SizedBox(height: 16.h),
                            _buildInputLabel(
                              'Berat Badan (kg)',
                              isRequired: false,
                            ),
                            _buildTextField(
                              controller: _weightController,
                              hintText: '12.4',
                              keyboardType: TextInputType.numberWithOptions(
                                decimal: true,
                              ),
                            ),
                            SizedBox(height: 16.h),
                            _buildInputLabel(
                              'Tinggi Badan (cm)',
                              isRequired: false,
                            ),
                            _buildTextField(
                              controller: _heightController,
                              hintText: '89',
                              keyboardType: TextInputType.numberWithOptions(
                                decimal: true,
                              ),
                            ),
                            SizedBox(height: 16.h),
                            _buildInputLabel(
                              'Lingkar Kepala (cm)',
                              isRequired: false,
                            ),
                            _buildTextField(
                              controller: _headCircumController,
                              hintText: '47',
                              keyboardType: TextInputType.numberWithOptions(
                                decimal: true,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    SizedBox(height: 16.h),
                    BlocConsumer<AddGrowthReportCubit, AddGrowthReportState>(
                      listener: (context, state) {
                        if (state is AddGrowthReportSuccess) {
                          crudFlag = true;
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text('Data berhasil disimpan!'),
                              backgroundColor: Color(0xFF00B14F),
                            ),
                          );
                          context.pop(true);
                        } else if (state is AddGrowthReportError) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text(state.message),
                              backgroundColor: Colors.red,
                            ),
                          );
                        }
                      },
                      builder: (context, state) {
                        return SizedBox(
                          width: double.infinity,
                          height: 50,
                          child: ElevatedButton(
                            onPressed: state is AddGrowthReportLoading
                                ? null
                                : () => _submitData(context),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: const Color(
                                0xFF00B14F,
                              ), // Hijau Nuzagizi
                              foregroundColor: Colors.white,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(14.r),
                              ),
                              elevation: 0,
                            ),
                            child: state is AddGrowthReportLoading
                                ? SizedBox(
                                    width: 24.w,
                                    height: 24.w,
                                    child: const CircularProgressIndicator(
                                      color: Color(0xFF00A735),
                                      strokeWidth: 2,
                                    ),
                                  )
                                : Text(
                                    'Simpan',
                                    style: TextStyle(
                                      fontFamily: 'PlusJakartaSans',
                                      fontWeight: FontWeight.w600,
                                      fontSize: 15.sp,
                                    ),
                                  ),
                          ),
                        );
                      },
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildInputLabel(String text, {bool isRequired = true}) {
    return Padding(
      padding: EdgeInsets.only(bottom: 8.h),
      child: RichText(
        text: TextSpan(
          text: text,
          style: TextStyle(
            fontFamily: 'PlusJakartaSans',
            color: Colors.black87,
            fontSize: 12.sp,
            fontWeight: FontWeight.w600,
          ),
          children: [
            if (isRequired)
              TextSpan(
                text: ' *',
                style: TextStyle(
                  fontFamily: 'PlusJakartaSans',
                  fontWeight: FontWeight.w600,
                  color: Colors.red,
                ),
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildTextField({
    required String hintText,
    TextEditingController? controller,
    TextInputType? keyboardType,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8.r),
        border: Border.all(color: const Color(0xFFE0E0E0)),
      ),
      child: TextField(
        controller: controller,
        keyboardType: keyboardType,
        decoration: InputDecoration(
          hintText: hintText,
          hintStyle: TextStyle(
            fontFamily: 'PlusJakartaSans',
            fontWeight: FontWeight.w500,
            color: Colors.black54,
            fontSize: 13.sp,
          ),
          border: InputBorder.none,
          contentPadding: EdgeInsets.symmetric(
            horizontal: 12.w,
            vertical: 14.h,
          ),
        ),
        style: TextStyle(
          fontFamily: 'PlusJakartaSans',
          fontWeight: FontWeight.w500,
          color: Colors.black87,
          fontSize: 14.sp,
        ),
      ),
    );
  }
}
