import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

Widget buildStepHeader(String stepName, String title) {
  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(
        stepName,
        style: TextStyle(
          fontFamily: 'PlusJakartaSans',
          color: Colors.grey,
          fontSize: 12.sp,
          fontWeight: FontWeight.w500,
        ),
      ),
      SizedBox(height: 4.h),
      Text(
        title,
        style: TextStyle(
          fontFamily: 'PlusJakartaSans',
          color: Colors.black87,
          fontSize: 16.sp,
          fontWeight: FontWeight.w600,
        ),
      ),
    ],
  );
}

Widget buildLabel(String text, {bool isRequired = true}) {
  return Padding(
    padding: EdgeInsets.only(bottom: 8.0.h),
    child: RichText(
      text: TextSpan(
        text: text,
        style: TextStyle(
          fontFamily: 'PlusJakartaSans',
          color: Colors.black87,
          fontSize: 14.sp,
          fontWeight: FontWeight.w600,
        ),
        children: [
          if (isRequired)
            const TextSpan(
              text: '*',
              style: TextStyle(color: Colors.red),
            ),
        ],
      ),
    ),
  );
}

Widget buildTextField({required String hint, IconData? suffixIcon}) {
  return TextFormField(
    decoration: InputDecoration(
      hintText: hint,
      hintStyle: TextStyle(
        fontFamily: 'PlusJakartaSans',
        color: Colors.grey,
        fontWeight: FontWeight.w500,
      ),
      contentPadding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 14.h),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10.r),
        borderSide: BorderSide(color: Colors.grey.shade300),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10.r),
        borderSide: const BorderSide(color: Color(0xFF00A735)),
      ),
      suffixIcon: suffixIcon != null
          ? Icon(suffixIcon, color: Colors.grey, size: 20.sp)
          : null,
    ),
  );
}

Widget buildTextArea(String hint) {
  return TextFormField(
    maxLines: 4,
    decoration: InputDecoration(
      hintText: hint,
      hintStyle: TextStyle(
        fontFamily: 'PlusJakartaSans',
        color: Colors.grey,
        fontSize: 13.sp,
        fontWeight: FontWeight.w500,
      ),
      contentPadding: EdgeInsets.all(16.w),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10.r),
        borderSide: BorderSide(color: Colors.grey.shade300),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10.r),
        borderSide: const BorderSide(color: Color(0xFF00A735)),
      ),
    ),
  );
}

Widget buildRadioItem(String value) {
  return Row(
    mainAxisSize: MainAxisSize.min,
    children: [
      Radio<String>(
        value: value,
        activeColor: const Color(0xFF00A735),
        materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
      ),
      Text(
        value,
        style: TextStyle(
          fontFamily: 'PlusJakartaSans',
          color: Colors.black87,
          fontSize: 14.sp,
          fontWeight: FontWeight.w600,
        ),
      ),
    ],
  );
}

Widget buildRadioColumnItem(String value) {
  return Padding(
    padding: EdgeInsets.only(bottom: 8.0.h),
    child: Row(
      children: [
        SizedBox(
          width: 24.w,
          height: 24.w,
          child: Radio<String>(
            value: value,
            activeColor: const Color(0xFF00A735),
          ),
        ),
        SizedBox(width: 8.w),
        Expanded(
          child: Text(
            value,
            style: TextStyle(
              fontFamily: 'PlusJakartaSans',
              color: Colors.black87,
              fontSize: 13.sp,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
      ],
    ),
  );
}

Widget buildChip(String label, bool isSelected, VoidCallback onTap) {
  return GestureDetector(
    onTap: onTap,
    child: Container(
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
      decoration: BoxDecoration(
        color: isSelected ? const Color(0xFF00A735) : Colors.white,
        borderRadius: BorderRadius.circular(20.r),
        border: Border.all(
          color: isSelected ? const Color(0xFF00A735) : Colors.grey.shade300,
        ),
      ),
      child: Text(
        label,
        style: TextStyle(
          fontFamily: 'PlusJakartaSans',
          color: isSelected ? Colors.white : Colors.grey.shade600,
          fontSize: 13.sp,
          fontWeight: isSelected ? FontWeight.w500 : FontWeight.normal,
        ),
      ),
    ),
  );
}

Widget buildActionChip(String label, Color color) {
  return Container(
    padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
    decoration: BoxDecoration(
      color: color,
      borderRadius: BorderRadius.circular(20.r),
    ),
    child: Text(
      label,
      style: TextStyle(
        fontFamily: 'PlusJakartaSans',
        color: Colors.white,
        fontSize: 13.sp,
        fontWeight: FontWeight.w500,
      ),
    ),
  );
}

Widget buildOtherBox(
  String hint,
  TextEditingController controller,
  VoidCallback onChanged, {
  VoidCallback? onTap,
}) {
  return Container(
    width: double.infinity,
    padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 24.h),
    decoration: BoxDecoration(
      color: const Color(0xFFFFFFFFA),
      borderRadius: BorderRadius.circular(16.r),
      border: Border.all(color: const Color(0xFFD2D2D2), width: 1),
      boxShadow: [
        BoxShadow(
          color: const Color(0x0D000000),
          blurRadius: 10,
          offset: Offset.zero,
        ),
      ],
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          'Lainnya',
          style: TextStyle(
            fontFamily: 'PlusJakartaSans',
            color: const Color(0xFF6A6A6A),
            fontSize: 14.sp,
            fontWeight: FontWeight.w600,
          ),
        ),
        SizedBox(height: 8.h),
        GestureDetector(
          onTap: onTap,
          child: CustomPaint(
            painter: _DashedBorderPainter(
              color: const Color(0xFF00A735),
              strokeWidth: 1,
              dashWidth: 6,
              dashSpace: 6,
              borderRadius: 8.r,
            ),
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 48.w, vertical: 12.h),
              decoration: BoxDecoration(
                color: const Color(0xFFE3F3E8),
                borderRadius: BorderRadius.circular(8.r),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.add,
                    color: const Color(0xFF00A735),
                    size: 12.sp,
                  ),
                  SizedBox(width: 8.w),
                  if (onTap == null)
                    Expanded(
                      child: TextFormField(
                        controller: controller,
                        onChanged: (val) => onChanged(),
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontFamily: 'PlusJakartaSans',
                          color: const Color(0xFF00A735),
                          fontSize: 14.sp,
                          fontWeight: FontWeight.w500,
                        ),
                        decoration: InputDecoration(
                          hintText: hint,
                          hintStyle: TextStyle(
                            fontFamily: 'PlusJakartaSans',
                            color: const Color(0xFF00A735),
                            fontSize: 14.sp,
                            fontWeight: FontWeight.w500,
                          ),
                          border: InputBorder.none,
                          enabledBorder: InputBorder.none,
                          focusedBorder: InputBorder.none,
                          contentPadding: EdgeInsets.zero,
                          isDense: true,
                        ),
                      ),
                    )
                  else
                    Text(
                      hint,
                      style: TextStyle(
                        fontFamily: 'PlusJakartaSans',
                        color: const Color(0xFF00A735),
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                ],
              ),
            ),
          ),
        ),
      ],
    ),
  );
}

// Custom painter for dashed border
class _DashedBorderPainter extends CustomPainter {
  final Color color;
  final double strokeWidth;
  final double dashWidth;
  final double dashSpace;
  final double borderRadius;

  _DashedBorderPainter({
    required this.color,
    required this.strokeWidth,
    required this.dashWidth,
    required this.dashSpace,
    required this.borderRadius,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = strokeWidth
      ..style = PaintingStyle.stroke;

    final path = Path()
      ..addRRect(
        RRect.fromRectAndRadius(
          Rect.fromLTWH(0, 0, size.width, size.height),
          Radius.circular(borderRadius),
        ),
      );

    final dashPath = _createDashedPath(path, dashWidth, dashSpace);
    canvas.drawPath(dashPath, paint);
  }

  Path _createDashedPath(Path source, double dashWidth, double dashSpace) {
    final dashedPath = Path();
    for (final metric in source.computeMetrics()) {
      double distance = 0.0;
      while (distance < metric.length) {
        final nextDistance = distance + dashWidth;
        final extractPath = metric.extractPath(
          distance,
          nextDistance > metric.length ? metric.length : nextDistance,
        );
        dashedPath.addPath(extractPath, Offset.zero);
        distance = nextDistance + dashSpace;
      }
    }
    return dashedPath;
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

Widget buildPreferencesSection({
  required String title,
  required List<String> availableItems,
  required List<String> selectedItems,
  required bool isOtherSelected,
  required ValueChanged<String> onItemToggled,
  required VoidCallback onOtherToggled,
  required String otherHint,
  required TextEditingController otherController,
  required VoidCallback onOtherChanged,
  VoidCallback? onOtherTap,
}) {
  // Get items that are selected but not in availableItems
  final additionalItems = selectedItems
      .where((item) => !availableItems.contains(item))
      .toList();

  return Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: [
      Text(
        title,
        style: TextStyle(
          fontFamily: 'PlusJakartaSans',
          color: Colors.black87,
          fontWeight: FontWeight.w600,
          fontSize: 14.sp,
        ),
      ),
      SizedBox(height: 12.h),
      Wrap(
        spacing: 8.w,
        runSpacing: 8.h,
        children: [
          ...availableItems.map(
            (item) => buildChip(
              item,
              selectedItems.contains(item),
              () => onItemToggled(item),
            ),
          ),
          // Display additional selected items from bottomsheet
          ...additionalItems.map(
            (item) => buildChip(
              item,
              true, // Always selected since it's in selectedItems
              () => onItemToggled(item),
            ),
          ),
          buildChip('+ Lainnya', isOtherSelected, onOtherToggled),
        ],
      ),
      if (isOtherSelected) ...[ 
        SizedBox(height: 16.h),
        buildOtherBox(
          otherHint,
          otherController,
          onOtherChanged,
          onTap: onOtherTap,
        ),
      ],
      SizedBox(height: 24.h),
    ],
  );
}
