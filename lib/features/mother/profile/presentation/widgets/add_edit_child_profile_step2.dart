import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:nusagizi/features/mother/profile/presentation/cubit/add_edit_profile_cubit.dart';
import 'package:nusagizi/features/mother/profile/presentation/widgets/health_history_selection_sheet.dart';
import 'package:nusagizi/features/mother/profile/presentation/widgets/edit_child_profile_helpers.dart';

class AddEditChildProfileStep2 extends StatefulWidget {
  const AddEditChildProfileStep2({super.key});

  @override
  State<AddEditChildProfileStep2> createState() =>
      _AddEditChildProfileStep2State();
}

class _AddEditChildProfileStep2State extends State<AddEditChildProfileStep2> {
  String _food = 'Tidak', _chronic = 'Tidak', _diet = 'Tidak';
  final Map<String, List<String>> _allergies = {
    'food': [],
    'medicine': [],
    'animal': [],
    'others': [],
  };
  final _conditions = <String>[];
  final _diets = <String>[];

  static const _items = {
    'food': [
      'Daging Sapi',
      'Daging Ayam',
      'Hati Sapi',
      'Hati Ayam',
      'Ikan bandeng',
      'Ikan bawal',
      'Ikan cakalang',
      'Ikan kembung',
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
    'medicine': [
      'Penisilin',
      'Sulfonamida',
      'Sefalosporin',
      'Ibuprofen',
      'Asam Mefenamat',
      'Parasetamol',
      'Karbamazepin',
      'Fenitoin',
      'Vaksin',
    ],
    'animal': [
      'Kucing',
      'Anjing',
      'Burung/Unggas',
      'Kelinci',
      'Hamster',
      'Lebah',
      'Nyamuk',
      'Kutu Hewan',
    ],
    'others': [
      'Debu',
      'Udara dingin',
      'Serbuk sari',
      'Jamur',
      'Lateks',
      'Sabun',
      'Sinar Matahari',
      'Asap rokok',
    ],
    'Kondisi kronis': [
      'Jantung (PJB)',
      'Diabetes Melitus',
      'Asma',
      'Epilepsi',
      'Thalassemia',
      'Gangguan Ginjal',
      'Celiac',
      'Anemia',
      'Dermatitis / Eksim',
      'Celebral Palsy',
      'Gerd',
    ],
    'Diet khusus': [
      'Debu',
      'Anjing',
      'Burung/Unggas',
      'Kelinci',
      'Hamster',
      'Lebah',
      'Nyamuk',
      'Kutu Hewan',
    ],
  };

  static const _sheetConfig = {
    'food': [
      'Pilih Bahan Pantangan',
      'Bahan terpilih tidak akan dipakai sebagai bahan utama, pengganti, maupun selingan.',
      'Cari bahan, contoh pisang atau tahu',
    ],
    'medicine': ['Pilih Obat', 'Pilih obat yang pantang dikonsumsi'],
    'animal': ['Pilih Binatang', 'Pilih binatang yang dihindari'],
    'others': ['Lainnya', 'Pilih alergi lainnya'],
    'Kondisi kronis': ['Kondisi Kronis', 'Pilih kondisi kronis'],
    'Diet khusus': ['Diet Khusus', 'Pilih diet khusus'],
  };

  @override
  void initState() {
    super.initState();
    final cubit = context.read<AddEditProfileCubit>();
    final state = cubit.state;

    for (final entry in state.allergies.entries) {
      if (_allergies.containsKey(entry.key)) {
        _allergies[entry.key]!.addAll(entry.value);
      }
    }
    _conditions.addAll(state.chronicDiseases);
    _diets.addAll(state.diets);

    _food = _allergies.values.any((items) => items.isNotEmpty)
        ? 'Ada'
        : 'Tidak';
    _chronic = _conditions.isNotEmpty ? 'Ada' : 'Tidak';
    _diet = _diets.isNotEmpty ? 'Ada' : 'Tidak';
  }

  void _updateCubit() {
    final cubit = context.read<AddEditProfileCubit>();

    cubit.updateStep2(
      allergies: {
        for (final entry in _allergies.entries)
          if (entry.value.isNotEmpty) entry.key: List<String>.from(entry.value),
      },
      chronicDiseases: List<String>.from(_conditions),
      diets: List<String>.from(_diets),
    );
  }

  void _setStatus(String target, String value) {
    setState(() {
      switch (target) {
        case 'food':
          _food = value;
          if (value == 'Tidak') {
            for (final items in _allergies.values) {
              items.clear();
            }
          }
          break;
        case 'chronic':
          _chronic = value;
          if (value == 'Tidak') _conditions.clear();
          break;
        case 'diet':
          _diet = value;
          if (value == 'Tidak') _diets.clear();
          break;
      }
      _updateCubit();
    });
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: EdgeInsets.symmetric(horizontal: 20.w),
      keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          buildStepHeader('Langkah 2', 'Riwayat Kesehatan & Alergi'),
          SizedBox(height: 32.h),
          _question('Ada alergi makanan?', _food, (v) => _setStatus('food', v)),
          if (_food == 'Ada') ...[SizedBox(height: 12.h), _allergyCard()],
          SizedBox(height: 24.h),
          _question(
            'Ada kondisi kronis?',
            _chronic,
            (v) => _setStatus('chronic', v),
          ),
          if (_chronic == 'Ada') ...[
            SizedBox(height: 12.h),
            _singleCard(
              'Kondisi Kronis',
              'kondisi kesehatan anak',
              Icons.warning_amber_rounded,
              const Color(0xFFE33629),
              _conditions,
              'Kondisi kronis',
            ),
          ],
          SizedBox(height: 24.h),
          _question('Ada diet khusus?', _diet, (v) => _setStatus('diet', v)),
          if (_diet == 'Ada') ...[
            SizedBox(height: 12.h),
            _singleCard(
              'Diet Khusus',
              'pola makan yang perlu diikuti',
              Icons.restaurant_menu_rounded,
              const Color(0xFF454545),
              _diets,
              'Diet khusus',
            ),
          ],
          SizedBox(height: 28.h),
        ],
      ),
    );
  }

  Widget _question(String label, String value, ValueChanged<String> onChange) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        buildLabel(label, isRequired: true),
        SizedBox(height: 4.h),
        Row(
          children: [
            _radio('Ada', value == 'Ada', () => onChange('Ada')),
            SizedBox(width: 32.w),
            _radio('Tidak', value == 'Tidak', () => onChange('Tidak')),
          ],
        ),
      ],
    );
  }

  Widget _radio(String label, bool selected, VoidCallback onTap) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(18.r),
      child: Padding(
        padding: EdgeInsets.symmetric(vertical: 4.h),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 18.w,
              height: 18.w,
              padding: EdgeInsets.all(3.w),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  color: selected
                      ? const Color(0xFF00A735)
                      : const Color(0xFF909090),
                ),
              ),
              child: selected
                  ? const DecoratedBox(
                      decoration: BoxDecoration(
                        color: Color(0xFF00A735),
                        shape: BoxShape.circle,
                      ),
                    )
                  : null,
            ),
            SizedBox(width: 8.w),
            Text(
              label,
              style: TextStyle(
                fontFamily: 'PlusJakartaSans',
                fontSize: 14.sp,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _allergyCard() {
    return Container(
      padding: EdgeInsets.all(20.w),
      decoration: BoxDecoration(
        color: const Color(0xFFFFFFFA),
        borderRadius: BorderRadius.circular(16.r),
        boxShadow: [
          BoxShadow(color: Colors.black.withValues(alpha: .05), blurRadius: 10),
        ],
      ),
      child: Column(
        children: [
          _category(
            'Pantangan/Alergi',
            'hindari makanan ini',
            Icons.cancel,
            const Color(0xFFDA2B1E),
            _allergies['food']!,
            'food',
          ),
          Padding(
            padding: EdgeInsets.symmetric(vertical: 12.h),
            child: Divider(
              height: 1,
              color: const Color(0xFFD2D2D2).withValues(alpha: .2),
            ),
          ),
          _category(
            'Obat',
            'hindari obat-obatan ini',
            Icons.warning_amber_rounded,
            const Color(0xFFF97316),
            _allergies['medicine']!,
            'medicine',
          ),
          Padding(
            padding: EdgeInsets.symmetric(vertical: 12.h),
            child: Divider(
              height: 1,
              color: const Color(0xFFD2D2D2).withValues(alpha: .2),
            ),
          ),
          _category(
            'Binatang',
            'hindari binatang berikut',
            Icons.warning_amber_rounded,
            const Color(0xFFFFC53C),
            _allergies['animal']!,
            'animal',
          ),
          Padding(
            padding: EdgeInsets.symmetric(vertical: 12.h),
            child: Divider(
              height: 1,
              color: const Color(0xFFD2D2D2).withValues(alpha: .2),
            ),
          ),
          _category(
            'Lainnya',
            'pemicu alergi lainnya',
            Icons.info_outline_rounded,
            const Color(0xFF454545),
            _allergies['others']!,
            'others',
          ),
        ],
      ),
    );
  }

  Widget _singleCard(
    String title,
    String subtitle,
    IconData icon,
    Color color,
    List<String> values,
    String key,
  ) {
    return Container(
      padding: EdgeInsets.all(20.w),
      decoration: BoxDecoration(
        color: const Color(0xFFFFFFFA),
        borderRadius: BorderRadius.circular(16.r),
        boxShadow: [
          BoxShadow(color: Colors.black.withValues(alpha: .05), blurRadius: 10),
        ],
      ),
      child: Column(
        children: [_category(title, subtitle, icon, color, values, key)],
      ),
    );
  }

  Widget _category(
    String title,
    String description,
    IconData icon,
    Color color,
    List<String> values,
    String key,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(icon, color: color, size: 12.sp),
            SizedBox(width: 8.w),
            Text(
              title,
              style: TextStyle(
                fontFamily: 'PlusJakartaSans',
                fontSize: 14.sp,
                fontWeight: FontWeight.w600,
                color: color,
              ),
            ),
            SizedBox(width: 4.w),
            Expanded(
              child: Text(
                description,
                style: TextStyle(
                  fontFamily: 'PlusJakartaSans',
                  fontSize: 12.sp,
                  fontWeight: FontWeight.w500,
                  color: const Color(0xFF909090),
                ),
              ),
            ),
          ],
        ),
        if (values.isNotEmpty) ...[
          SizedBox(height: 12.h),
          Wrap(
            spacing: 8.w,
            runSpacing: 8.h,
            children: values
                .map(
                  (value) => Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: 12.w,
                      vertical: 6.h,
                    ),
                    decoration: BoxDecoration(
                      color: color.withValues(alpha: .14),
                      border: Border.all(color: color, width: .5),
                      borderRadius: BorderRadius.circular(100.r),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          value,
                          style: TextStyle(
                            fontFamily: 'PlusJakartaSans',
                            fontSize: 12.sp,
                            fontWeight: FontWeight.w500,
                            color: color,
                          ),
                        ),
                        SizedBox(width: 8.w),
                        InkWell(
                          onTap: () {
                            setState(() {
                              values.remove(value);
                            });
                            _updateCubit();
                          },
                          child: Icon(Icons.close, color: color, size: 12.sp),
                        ),
                      ],
                    ),
                  ),
                )
                .toList(),
          ),
        ],
        SizedBox(height: 12.h),
        Row(
          children: [
            Expanded(
              child: Container(
                height: 44.h,
                padding: EdgeInsets.symmetric(horizontal: 12.w),
                alignment: Alignment.centerLeft,
                decoration: BoxDecoration(
                  border: Border.all(color: const Color(0xFFD2D2D2)),
                  borderRadius: BorderRadius.circular(8.r),
                ),
                child: Text(
                  values.isEmpty ? 'Belum ada pilihan' : values.join(', '),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontFamily: 'PlusJakartaSans',
                    fontSize: 14.sp,
                    color: const Color(0xFF909090),
                  ),
                ),
              ),
            ),
            SizedBox(width: 8.w),
            InkWell(
              onTap: () async {
                final config = _sheetConfig[key]!;
                final result = await HealthHistorySelectionSheet.show(
                  context,
                  title: config[0],
                  description: config[1],
                  options: _items[key] ?? [],
                  initialSelected: values,
                  searchHint: config.length > 2 ? config[2] : null,
                );

                if (result != null) {
                  setState(() {
                    values
                      ..clear()
                      ..addAll(result);
                    _updateCubit();
                  });
                }
              },
              borderRadius: BorderRadius.circular(8.r),
              child: Container(
                width: 44.w,
                height: 44.w,
                decoration: BoxDecoration(
                  color: const Color(0xFFD2D2D2).withValues(alpha: .2),
                  border: Border.all(color: const Color(0xFFD2D2D2)),
                  borderRadius: BorderRadius.circular(8.r),
                ),
                child: Icon(
                  Icons.add,
                  size: 20.sp,
                  color: const Color(0xFF909090),
                ),
              ),
            ),
          ],
        ),
        SizedBox(height: 8.h),
        Text(
          'Tekan tombol + untuk memilih dari daftar',
          style: TextStyle(
            fontFamily: 'PlusJakartaSans',
            fontSize: 12.sp,
            color: const Color(0xFF909090),
            height: 1.5,
          ),
        ),
      ],
    );
  }
}
