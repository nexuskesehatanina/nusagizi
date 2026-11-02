import 'package:dartz/dartz.dart';
import 'package:nusagizi/core/error/failures.dart';
import 'package:nusagizi/core/usecase/usecase.dart';
import 'package:nusagizi/features/caregiver/home/domain/entities/caregiver_daily_shop_group_entity.dart';
import 'package:nusagizi/features/caregiver/home/domain/repositories/caregiver_home_repository.dart';

class GetCaregiverDailyShopUseCase
    implements UseCase<List<CaregiverDailyShopGroupEntity>, DateTime> {
  final CaregiverHomeRepository repository;

  GetCaregiverDailyShopUseCase({required this.repository});

  @override
  Future<Either<Failure, List<CaregiverDailyShopGroupEntity>>> call(
    DateTime params,
  ) async {
    return await repository.getCaregiverDailyShop(params);
  }
}
