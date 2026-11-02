import 'package:dartz/dartz.dart';
import 'package:nusagizi/core/error/exceptions.dart';
import 'package:nusagizi/core/error/failures.dart';
import 'package:nusagizi/features/mother/profile/data/datasources/alarm_remote_data_source.dart';
import 'package:nusagizi/features/mother/profile/domain/entities/alarm_entity.dart';
import 'package:nusagizi/features/mother/profile/domain/repositories/alarm_repository.dart';

class AlarmRepositoryImpl implements AlarmRepository {
  final AlarmRemoteDataSource remoteDataSource;

  AlarmRepositoryImpl({required this.remoteDataSource});

  @override
  Future<Either<Failure, List<AlarmEntity>>> getAlarms() async {
    try {
      final result = await remoteDataSource.getAlarms();
      return Right(result);
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.message));
    } catch (e) {
      return Left(ServerFailure(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, AlarmEntity>> toggleAlarm(String mealTime) async {
    try {
      final result = await remoteDataSource.toggleAlarm(mealTime);
      return Right(result);
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.message));
    } catch (e) {
      return Left(ServerFailure(message: e.toString()));
    }
  }
}
