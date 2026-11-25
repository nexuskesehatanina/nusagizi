import 'package:nusagizi/features/mother/profile/domain/entities/mother_profile_entity.dart';

class MotherProfileModel extends MotherProfileEntity {
  const MotherProfileModel({
    required super.id,
    required super.userId,
    required super.fullName,
    required super.email,
    super.phoneNumber,
    super.photoUrl,
    super.friendCode,
  });

  factory MotherProfileModel.fromJson(Map<String, dynamic> json) {
    return MotherProfileModel(
      id: json['id'] as String? ?? '',
      userId: json['user_id'] as String? ?? '',
      fullName: json['full_name'] as String? ?? '',
      email: json['email'] as String? ?? '',
      phoneNumber: json['phone_number'] as String?,
      photoUrl: json['photo_url'] as String?,
      friendCode: json['friend_code'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'user_id': userId,
      'full_name': fullName,
      'email': email,
      'phone_number': phoneNumber,
      'photo_url': photoUrl,
      'friend_code': friendCode,
    };
  }

  factory MotherProfileModel.fromEntity(MotherProfileEntity entity) {
    return MotherProfileModel(
      id: entity.id,
      userId: entity.userId,
      fullName: entity.fullName,
      email: entity.email,
      phoneNumber: entity.phoneNumber,
      photoUrl: entity.photoUrl,
      friendCode: entity.friendCode,
    );
  }
}
