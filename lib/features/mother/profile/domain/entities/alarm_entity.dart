import 'package:equatable/equatable.dart';

class AlarmEntity extends Equatable {
  final String mealTime;
  final String title;
  final String time;
  final bool isActive;

  const AlarmEntity({
    required this.mealTime,
    required this.title,
    required this.time,
    required this.isActive,
  });

  @override
  List<Object?> get props => [mealTime, title, time, isActive];
}
