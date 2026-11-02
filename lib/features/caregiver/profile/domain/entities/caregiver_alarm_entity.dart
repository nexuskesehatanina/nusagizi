import 'package:equatable/equatable.dart';

class CaregiverAlarmEntity extends Equatable {
  final int id;
  final String title;
  final String time;
  final bool isActive;

  const CaregiverAlarmEntity({
    required this.id,
    required this.title,
    required this.time,
    required this.isActive,
  });

  @override
  List<Object?> get props => [id, title, time, isActive];
}
