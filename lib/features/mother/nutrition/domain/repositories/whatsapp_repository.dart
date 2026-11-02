import 'package:dartz/dartz.dart';
import 'package:nusagizi/core/error/failures.dart';

abstract class WhatsAppRepository {
  Future<Either<Failure, void>> sendMessage({
    required String phoneNumber,
    required String message,
  });
}
