import 'package:equatable/equatable.dart';

class MotherProfileEntity extends Equatable {
  final String id;
  final String userId;
  final String fullName;
  final String email;
  final String? phoneNumber;
  final String? photoUrl;
  final String? friendCode;

  const MotherProfileEntity({
    required this.id,
    required this.userId,
    required this.fullName,
    required this.email,
    this.phoneNumber,
    this.photoUrl,
    this.friendCode,
  });

  @override
  List<Object?> get props => [
    id,
    userId,
    fullName,
    email,
    phoneNumber,
    photoUrl,
    friendCode,
  ];
}
