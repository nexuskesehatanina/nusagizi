import 'package:dartz/dartz.dart';
import 'package:nusagizi/core/error/failures.dart';
import 'package:nusagizi/features/mother/nutrition/data/datasources/whatssapp_service.dart';
import 'package:nusagizi/features/mother/nutrition/domain/repositories/whatsapp_repository.dart';

class WhatsAppRepositoryImpl implements WhatsAppRepository {
  final WhatsAppService service;

  WhatsAppRepositoryImpl({required this.service});

  @override
  Future<Either<Failure, void>> sendMessage({
    required String phoneNumber,
    required String message,
  }) async {
    try {
      final isLaunched = await service.launch(
        phoneNumber: phoneNumber,
        message: message,
      );

      if (!isLaunched) {
        return const Left(
          ServerFailure(message: 'Gagal membuka WhatsApp.'),
        );
      }

      return const Right(null);
    } catch (e) {
      return Left(ServerFailure(message: e.toString()));
    }
  }
}
