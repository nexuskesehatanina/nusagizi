import 'package:dartz/dartz.dart';
import 'package:nusagizi/core/error/failures.dart';
import 'package:nusagizi/core/usecase/usecase.dart';
import 'package:nusagizi/features/mother/profile/domain/entities/alarm_entity.dart';
import 'package:nusagizi/features/mother/profile/domain/repositories/alarm_repository.dart';

class ToggleAlarmUseCase implements UseCase<AlarmEntity, String> {
  final AlarmRepository repository;

  ToggleAlarmUseCase({required this.repository});

  @override
  Future<Either<Failure, AlarmEntity>> call(String params) {
    return repository.toggleAlarm(params);
  }
}
