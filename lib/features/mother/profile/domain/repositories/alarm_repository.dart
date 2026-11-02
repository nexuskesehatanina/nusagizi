import 'package:dartz/dartz.dart';
import 'package:nusagizi/core/error/failures.dart';
import 'package:nusagizi/features/mother/profile/domain/entities/alarm_entity.dart';

abstract class AlarmRepository {
  Future<Either<Failure, List<AlarmEntity>>> getAlarms();
  Future<Either<Failure, AlarmEntity>> toggleAlarm(String mealTime);
}
