import 'package:dartz/dartz.dart';
import 'package:nusagizi/core/error/failures.dart';
import 'package:nusagizi/core/usecase/usecase.dart';
import 'package:nusagizi/features/mother/profile/domain/entities/mother_profile_entity.dart';
import 'package:nusagizi/features/mother/profile/domain/repositories/mother_profile_repository.dart';

class GetMotherProfileUseCase implements UseCaseNoParams<MotherProfileEntity> {
  final MotherProfileRepository repository;

  GetMotherProfileUseCase({required this.repository});

  @override
  Future<Either<Failure, MotherProfileEntity>> call() {
    return repository.getMotherProfile();
  }
}
