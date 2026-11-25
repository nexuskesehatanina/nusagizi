import 'package:dio/dio.dart';
import 'package:nusagizi/core/error/exceptions.dart';
import 'package:nusagizi/features/caregiver/profile/data/models/caregiver_profile_model.dart';
import 'package:nusagizi/features/caregiver/profile/data/models/update_caregiver_profile_request_model.dart';

abstract class CaregiverProfileService {
  Future<CaregiverProfileModel> getCaregiverProfile();
  Future<void> updateCaregiverProfile(UpdateCaregiverProfileRequestModel data);
}

class CaregiverProfileServiceImpl implements CaregiverProfileService {
  final Dio _dio;

  CaregiverProfileServiceImpl({required Dio dio}) : _dio = dio;

  @override
  Future<CaregiverProfileModel> getCaregiverProfile() async {
    try {
      final response = await _dio.get('/user');
      if (response.statusCode == 200) {
        return CaregiverProfileModel.fromJson(response.data);
      } else {
        throw const ServerException(message: 'Gagal mengambil data profil');
      }
    } on DioException catch (e) {
      throw ServerException(
        message: _extractErrorMessage(e, 'Gagal mengambil data profil'),
      );
    } catch (e) {
      throw ServerException(message: e.toString());
    }
  }

  @override
  Future<void> updateCaregiverProfile(
    UpdateCaregiverProfileRequestModel data,
  ) async {
    try {
      final response = await _dio.patch('/user', data: data.toJson());
      if (response.statusCode != 200) {
        throw const ServerException(message: 'Gagal memperbarui profil');
      }
    } on DioException catch (e) {
      throw ServerException(
        message: _extractErrorMessage(e, 'Gagal memperbarui profil'),
      );
    } catch (e) {
      throw ServerException(message: e.toString());
    }
  }

  String _extractErrorMessage(DioException e, String fallback) {
    final data = e.response?.data;
    if (data is Map) {
      final error = data['error'];
      if (error is Map && error['message'] != null) {
        return error['message'].toString();
      }
      if (error is String && error.isNotEmpty) {
        return error;
      }
      if (data['message'] != null) {
        return data['message'].toString();
      }
    } else if (data is String && data.isNotEmpty) {
      if (data.toLowerCase().contains('<html')) {
        return 'Server/Gateway Error (${e.response?.statusCode ?? 'timeout'})';
      }
      return data;
    }
    return e.message ?? fallback;
  }
}
