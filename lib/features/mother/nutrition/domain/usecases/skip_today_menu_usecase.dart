import 'package:dartz/dartz.dart';
import 'package:nusagizi/core/error/failures.dart';
import 'package:nusagizi/core/usecase/usecase.dart';
import 'package:nusagizi/features/mother/nutrition/domain/repositories/nutrition_repository.dart';

class SkipTodayMenuUseCase implements UseCase<void, DateTime> {
  final NutritionRepository repository;

  SkipTodayMenuUseCase({required this.repository});

  @override
  Future<Either<Failure, void>> call(DateTime params) {
    return repository.skipTodayMenu(params);
  }
}
