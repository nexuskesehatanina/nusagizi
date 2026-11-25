import 'package:dartz/dartz.dart';
import 'package:nusagizi/core/error/failures.dart';
import 'package:nusagizi/core/usecase/usecase.dart';
import 'package:nusagizi/features/mother/social/domain/repositories/social_repository.dart';

class AddContactByFriendCodeUseCase implements UseCase<String, String> {
  final SocialRepository repository;

  AddContactByFriendCodeUseCase({required this.repository});

  /// [params] adalah friend_code 5 karakter milik user yang ingin ditambahkan.
  /// Mengembalikan contact_id (String) jika berhasil.
  @override
  Future<Either<Failure, String>> call(String params) {
    return repository.addContactByFriendCode(params);
  }
}
