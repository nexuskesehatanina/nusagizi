import 'package:dartz/dartz.dart';
import 'package:nusagizi/core/error/failures.dart';
import 'package:nusagizi/features/mother/profile/data/models/checkin_token_model.dart';
import 'package:nusagizi/features/mother/profile/domain/entities/mother_profile_entity.dart';

abstract class MotherProfileRepository {
  Future<Either<Failure, CheckinTokenModel>> generateCheckinToken(
    String childId,
  );
  Future<Either<Failure, MotherProfileEntity>> getMotherProfile();
}
