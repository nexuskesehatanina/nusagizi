import 'package:flutter/material.dart';

typedef AlarmVisuals = (IconData icon, Color iconColor, Color bgColor);

class AlarmUiHelper {
  static AlarmVisuals getVisuals(String mealTime, String title) {
    switch (mealTime) {
      case 'breakfast':
        return (
          Icons.wb_twilight,
          const Color(0xFFFF9800),
          const Color(0xFFFFF3E0),
        );
      case 'morning_snack':
      case 'afternoon_snack':
        return (Icons.apple, const Color(0xFFF44336), const Color(0xFFFFEBEE));
      case 'lunch':
        return (
          Icons.wb_sunny,
          const Color(0xFFFFC107),
          const Color(0xFFFFF8E1),
        );
      case 'dinner':
        return (
          Icons.nights_stay,
          const Color(0xFF2196F3),
          const Color(0xFFE3F2FD),
        );
      default:
        final lower = title.toLowerCase();
        if (lower.contains('sarapan')) {
          return (
            Icons.wb_twilight,
            const Color(0xFFFF9800),
            const Color(0xFFFFF3E0),
          );
        } else if (lower.contains('malam')) {
          return (
            Icons.nights_stay,
            const Color(0xFF2196F3),
            const Color(0xFFE3F2FD),
          );
        } else if (lower.contains('siang') && !lower.contains('selingan')) {
          return (
            Icons.wb_sunny,
            const Color(0xFFFFC107),
            const Color(0xFFFFF8E1),
          );
        }
        return (Icons.apple, const Color(0xFFF44336), const Color(0xFFFFEBEE));
    }
  }
}
