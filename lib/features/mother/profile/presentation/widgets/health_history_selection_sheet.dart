import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

/// Bottom sheet multi-pilih sesuai desain "Pop up - Pantangan / Obat /
/// Binatang / Lainnya / Kondisi Kronis / Diet Khusus" pada Figma NusaGizi.
class HealthHistorySelectionSheet extends StatefulWidget {
  const HealthHistorySelectionSheet({
    super.key,
    required this.title,
    required this.description,
    required this.options,
    required this.initialSelected,
    this.searchHint,
    this.maxSelection,
  });

  final String title;
  final String description;
  final List<String> options;
  final Set<String> initialSelected;

  final String? searchHint;
  final int? maxSelection;

  static Future<List<String>?> show(
    BuildContext context, {
    required String title,
    required String description,
    required List<String> options,
    required List<String> initialSelected,
    String? searchHint,
    int? maxSelection,
  }) {
    return showModalBottomSheet<List<String>>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => HealthHistorySelectionSheet(
        title: title,
        description: description,
        options: options,
        initialSelected: initialSelected.toSet(),
        searchHint: searchHint,
        maxSelection: maxSelection,
      ),
    );
  }

  @override
  State<HealthHistorySelectionSheet> createState() =>
      _HealthHistorySelectionSheetState();
}

class _HealthHistorySelectionSheetState
    extends State<HealthHistorySelectionSheet> {
  late final Set<String> _selected = {...widget.initialSelected};
  String _query = '';

  List<String> get _filteredOptions {
    if (_query.isEmpty) return widget.options;
    return widget.options
        .where((item) => item.toLowerCase().contains(_query.toLowerCase()))
        .toList();
  }

  bool get _isMaxedOut {
    final max = widget.maxSelection;
    return max != null && _selected.length >= max;
  }

  void _toggle(String item) {
    final isSelected = _selected.contains(item);
    if (!isSelected && _isMaxedOut) return;
    HapticFeedback.selectionClick();
    setState(() {
      if (isSelected) {
        _selected.remove(item);
      } else {
        _selected.add(item);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: MediaQuery.of(context).size.height * 0.85,
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      child: Column(
        children: [
          _buildHandleBar(),
          Expanded(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 20.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  SizedBox(height: 12.h),
                  _buildHeader(),
                  _buildDescription(),
                  if (widget.searchHint != null) ...[
                    SizedBox(height: 12.h),
                    _buildSearchField(),
                  ],
                  SizedBox(height: 12.h),
                  _buildCounter(),
                  Expanded(child: _buildOptionsGrid()),
                  SizedBox(height: 12.h),
                  _buildSubmitButton(),
                  SizedBox(height: 12.h),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHandleBar() {
    return Container(
      margin: EdgeInsets.only(top: 12.h, bottom: 12.h),
      width: 53.w,
      height: 4.h,
      decoration: BoxDecoration(
        color: const Color(0xFFD2D2D2),
        borderRadius: BorderRadius.circular(100.r),
      ),
    );
  }

  Widget _buildHeader() {
    return Row(
      children: [
        Expanded(
          child: Text(
            widget.title,
            style: TextStyle(
              fontFamily: 'PlusJakartaSans',
              fontSize: 16.sp,
              fontWeight: FontWeight.w600,
              color: const Color(0xFF202020),
            ),
          ),
        ),
        GestureDetector(
          onTap: () => Navigator.pop(context),
          child: Container(
            width: 24.w,
            height: 24.w,
            decoration: const BoxDecoration(
              color: Color(0xFFF3F4F6),
              shape: BoxShape.circle,
            ),
            child: Icon(
              Icons.close,
              size: 12.sp,
              color: const Color(0xFF202020),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildDescription() {
    return Padding(
      padding: EdgeInsets.only(bottom: 4.h),
      child: Text(
        widget.description,
        style: TextStyle(
          fontFamily: 'PlusJakartaSans',
          fontSize: 12.sp,
          height: 1.5,
          color: const Color(0xFF909090),
        ),
      ),
    );
  }

  Widget _buildSearchField() {
    return Container(
      height: 44.h,
      padding: EdgeInsets.symmetric(horizontal: 12.w),
      decoration: BoxDecoration(
        color: const Color(0xFFFFFFFA),
        borderRadius: BorderRadius.circular(8.r),
        border: Border.all(color: const Color(0xFFD2D2D2)),
      ),
      child: Row(
        children: [
          Icon(Icons.search, size: 16.sp, color: const Color(0xFF909090)),
          SizedBox(width: 8.w),
          Expanded(
            child: TextField(
              onChanged: (value) => setState(() => _query = value),
              style: TextStyle(
                fontFamily: 'PlusJakartaSans',
                fontSize: 12.sp,
                color: const Color(0xFF202020),
              ),
              decoration: InputDecoration(
                hintText: widget.searchHint,
                hintStyle: TextStyle(
                  fontFamily: 'PlusJakartaSans',
                  fontSize: 12.sp,
                  color: const Color(0xFF909090),
                ),
                border: InputBorder.none,
                isDense: true,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCounter() {
    return Padding(
      padding: EdgeInsets.only(bottom: 8.h),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          _buildCounterText(
            '${_filteredOptions.length} pilihan',
            const Color(0xFF6A6A6A),
          ),
          _buildCounterText(
            '${_selected.length} dipilih',
            const Color(0xFF00A735),
          ),
        ],
      ),
    );
  }

  Widget _buildCounterText(String text, Color color) {
    return Text(
      text,
      style: TextStyle(
        fontFamily: 'PlusJakartaSans',
        fontSize: 10.sp,
        fontWeight: FontWeight.w500,
        color: color,
      ),
    );
  }

  Widget _buildOptionsGrid() {
    return GridView.builder(
      itemCount: _filteredOptions.length,
      padding: EdgeInsets.only(top: 8.h),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 20.w,
        mainAxisSpacing: 16.h,
        mainAxisExtent: 46.h,
      ),
      itemBuilder: (context, index) {
        return _buildOptionButton(_filteredOptions[index]);
      },
    );
  }

  Widget _buildOptionButton(String item) {
    final isSelected = _selected.contains(item);
    return InkWell(
      onTap: () => _toggle(item),
      borderRadius: BorderRadius.circular(12.r),
      child: Container(
        padding: EdgeInsets.all(12.w),
        decoration: BoxDecoration(
          color: isSelected
              ? const Color(0xFF00A735).withValues(alpha: .08)
              : Colors.white,
          border: Border.all(
            color: isSelected
                ? const Color(0xFF00A735)
                : const Color(0xFFD2D2D2),
            width: 1,
          ),
          borderRadius: BorderRadius.circular(12.r),
        ),
        child: Row(
          children: [
            Expanded(
              child: Text(
                item,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontFamily: 'PlusJakartaSans',
                  fontSize: 12.sp,
                  fontWeight: FontWeight.w500,
                  color: isSelected
                      ? const Color(0xFF00A735)
                      : const Color(0xFF6A6A6A),
                ),
              ),
            ),
            _buildIndicatorCircle(isSelected),
          ],
        ),
      ),
    );
  }

  Widget _buildIndicatorCircle(bool isSelected) {
    return Container(
      width: 20.w,
      height: 20.w,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: isSelected ? const Color(0xFF00A735) : Colors.transparent,
        border: Border.all(
          color: isSelected ? const Color(0xFF00A735) : const Color(0xFFD2D2D2),
          width: 1,
        ),
      ),
      child: isSelected
          ? Icon(Icons.check, size: 12.sp, color: Colors.white)
          : null,
    );
  }

  Widget _buildSubmitButton() {
    return SizedBox(
      width: double.infinity,
      height: 48.h,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color(0xFF00A735),
          foregroundColor: const Color(0xFFFFFFFA),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8.r),
          ),
        ),
        onPressed: () => Navigator.pop(context, _selected.toList()),
        child: Text(
          'Selesai Memilih (${_selected.length})',
          style: TextStyle(
            fontFamily: 'PlusJakartaSans',
            fontSize: 14.sp,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
    );
  }
}
