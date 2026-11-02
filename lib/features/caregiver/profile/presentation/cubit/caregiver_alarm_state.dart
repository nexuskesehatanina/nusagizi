import 'package:equatable/equatable.dart';
import 'package:nusagizi/features/mother/profile/domain/entities/alarm_entity.dart';

abstract class CaregiverAlarmState extends Equatable {
  const CaregiverAlarmState();

  @override
  List<Object?> get props => [];
}

class CaregiverAlarmInitial extends CaregiverAlarmState {}

class CaregiverAlarmLoading extends CaregiverAlarmState {}

class CaregiverAlarmLoaded extends CaregiverAlarmState {
  final List<AlarmEntity> alarms;

  const CaregiverAlarmLoaded(this.alarms);

  @override
  List<Object> get props => [alarms];
}

class CaregiverAlarmError extends CaregiverAlarmState {
  final String message;

  const CaregiverAlarmError(this.message);

  @override
  List<Object> get props => [message];
}
