import 'package:nusagizi/features/mother/profile/domain/entities/alarm_entity.dart';

class AlarmModel extends AlarmEntity {
  const AlarmModel({
    required super.mealTime,
    required super.title,
    required super.time,
    required super.isActive,
  });

  AlarmModel copyWith({
    String? mealTime,
    String? title,
    String? time,
    bool? isActive,
  }) {
    return AlarmModel(
      mealTime: mealTime ?? this.mealTime,
      title: title ?? this.title,
      time: time ?? this.time,
      isActive: isActive ?? this.isActive,
    );
  }

  factory AlarmModel.fromJson(Map<String, dynamic> json) {
    return AlarmModel(
      mealTime: json['meal_time'] as String,
      title: json['title'] as String,
      time: json['time'] as String,
      isActive: json['is_active'] as bool,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'meal_time': mealTime,
      'title': title,
      'time': time,
      'is_active': isActive,
    };
  }
}
