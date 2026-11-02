import 'package:dartz/dartz.dart';
import 'package:nusagizi/core/error/failures.dart';
import 'package:nusagizi/core/usecase/usecase.dart';
import 'package:nusagizi/features/mother/profile/domain/entities/alarm_entity.dart';
import 'package:nusagizi/features/mother/profile/domain/repositories/alarm_repository.dart';

class GetAlarmsUseCase implements UseCaseNoParams<List<AlarmEntity>> {
  final AlarmRepository repository;

  GetAlarmsUseCase({required this.repository});

  @override
  Future<Either<Failure, List<AlarmEntity>>> call() {
    return repository.getAlarms();
  }
}
