import 'package:nusagizi/features/caregiver/profile/domain/entities/caregiver_alarm_entity.dart';

class CaregiverAlarmModel extends CaregiverAlarmEntity {
  const CaregiverAlarmModel({
    required super.id,
    required super.title,
    required super.time,
    required super.isActive,
  });

  factory CaregiverAlarmModel.fromJson(Map<String, dynamic> json) {
    return CaregiverAlarmModel(
      id: json['id'] as int,
      title: json['title'] as String,
      time: json['time'] as String,
      isActive: (json['is_active'] ?? json['isActive'] ?? false) as bool,
    );
  }

  Map<String, dynamic> toJson() {
    return {'id': id, 'title': title, 'time': time, 'is_active': isActive};
  }

  CaregiverAlarmModel copyWith({
    int? id,
    String? title,
    String? time,
    bool? isActive,
  }) {
    return CaregiverAlarmModel(
      id: id ?? this.id,
      title: title ?? this.title,
      time: time ?? this.time,
      isActive: isActive ?? this.isActive,
    );
  }
}
