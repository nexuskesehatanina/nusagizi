import 'package:dio/dio.dart';
import 'package:nusagizi/core/error/exceptions.dart';
import 'package:nusagizi/features/mother/profile/data/models/checkin_token_model.dart';
import 'package:nusagizi/features/mother/profile/data/models/mother_profile_model.dart';

abstract class MotherProfileService {
  Future<CheckinTokenModel> generateCheckinToken(String childId);
  Future<MotherProfileModel> getMotherProfile();
}

class MotherProfileServiceImpl implements MotherProfileService {
  final Dio _dio;

  MotherProfileServiceImpl({required Dio dio}) : _dio = dio;

  @override
  Future<CheckinTokenModel> generateCheckinToken(String childId) async {
    try {
      final res = await _dio.post(
        '/checkin/generate',
        data: {'childId': childId},
      );

      return CheckinTokenModel.fromJson(res.data as Map<String, dynamic>);
    } on DioException catch (e) {
      final code = e.response?.statusCode;
      final msg = (code == 404)
          ? 'Data anak tidak ditemukan.'
          : 'Gagal membuat QR Code. Silakan coba lagi.';
      throw ServerException(message: msg);
    } catch (e) {
      throw ServerException(message: e.toString());
    }
  }

  @override
  Future<MotherProfileModel> getMotherProfile() async {
    try {
      final response = await _dio.get('/mother-profiles');
      final data = response.data;
      final mapData = data is Map && data.containsKey('data')
          ? data['data']
          : data;
      return MotherProfileModel.fromJson(mapData as Map<String, dynamic>);
    } on DioException catch (e) {
      final data = e.response?.data;
      String? errorMessage;
      if (data is Map) {
        if (data['error'] is Map) {
          errorMessage = data['error']['message'];
        } else if (data['error'] is String) {
          errorMessage = data['error'];
        }
        errorMessage ??= data['message'];
      }
      throw ServerException(
        message: errorMessage ?? e.message ?? 'Gagal memuat profil ibu',
      );
    } catch (e) {
      throw ServerException(message: e.toString());
    }
  }
}
