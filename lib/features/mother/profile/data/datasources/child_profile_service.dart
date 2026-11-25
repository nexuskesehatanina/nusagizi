import 'package:dio/dio.dart';
import 'package:nusagizi/core/error/exceptions.dart';
import 'package:nusagizi/features/mother/profile/data/models/child_model.dart';
import 'package:nusagizi/features/mother/profile/data/models/child_profile_model.dart';
import 'package:nusagizi/features/mother/profile/data/models/child_profile_request_model.dart';

abstract class ChildProfileService {
  Future<List<ChildProfileModel>> getChildren();
  Future<ChildModel> getChildDetail(String childId);
  Future<void> addChildProfile(ChildProfileRequestModel data);
  Future<void> updateChildProfile(
    String childId,
    ChildProfileRequestModel data,
  );
  Future<void> deleteChildProfile(String childId);
}

class ChildProfileServiceImpl implements ChildProfileService {
  final Dio _dio;

  ChildProfileServiceImpl({required Dio dio}) : _dio = dio;

  @override
  Future<void> addChildProfile(ChildProfileRequestModel data) async {
    try {
      final response = await _dio.post('/children', data: data.toJson());

      if (response.statusCode == 201 || response.statusCode == 200) {
        return;
      } else {
        throw ServerException(
          message: 'Failed to add child profile: ${response.statusCode}',
        );
      }
    } on DioException catch (e) {
      throw ServerException(
        message: _extractErrorMessage(e, 'Failed to add child profile'),
      );
    } catch (e) {
      throw ServerException(message: e.toString());
    }
  }

  @override
  Future<void> updateChildProfile(
    String childId,
    ChildProfileRequestModel data,
  ) async {
    try {
      final response = await _dio.patch(
        '/children/$childId',
        data: data.toJson(),
      );

      if (response.statusCode != 200 && response.statusCode != 204) {
        throw ServerException(
          message: 'Failed to update child profile: ${response.statusCode}',
        );
      }
    } on DioException catch (e) {
      throw ServerException(
        message: _extractErrorMessage(e, 'Failed to update child profile'),
      );
    } catch (e) {
      throw ServerException(message: e.toString());
    }
  }

  @override
  Future<List<ChildProfileModel>> getChildren() async {
    try {
      final response = await _dio.get('/children');
      if (response.statusCode == 200) {
        dynamic rawData = response.data;
        if (rawData is List) {
          return rawData
              .whereType<Map>()
              .map(
                (json) =>
                    ChildProfileModel.fromJson(Map<String, dynamic>.from(json)),
              )
              .toList();
        } else if (rawData is Map && rawData['data'] is List) {
          return (rawData['data'] as List)
              .whereType<Map>()
              .map(
                (json) =>
                    ChildProfileModel.fromJson(Map<String, dynamic>.from(json)),
              )
              .toList();
        }
        return [];
      } else {
        throw ServerException(message: 'Gagal mengambil data anak');
      }
    } on DioException catch (e) {
      throw ServerException(
        message: _extractErrorMessage(e, 'Gagal mengambil data anak'),
      );
    } catch (e) {
      throw ServerException(message: e.toString());
    }
  }

  @override
  Future<void> deleteChildProfile(String childId) async {
    try {
      final response = await _dio.delete('/children/$childId');

      if (response.statusCode != 200 && response.statusCode != 204) {
        throw ServerException(
          message: 'Failed to delete child profile: ${response.statusCode}',
        );
      }
    } on DioException catch (e) {
      throw ServerException(
        message: _extractErrorMessage(e, 'Failed to delete child profile'),
      );
    } catch (e) {
      throw ServerException(message: e.toString());
    }
  }

  @override
  Future<ChildModel> getChildDetail(String childId) async {
    try {
      final response = await _dio.get('/children/$childId/profile');
      if (response.statusCode == 200) {
        dynamic rawData = response.data;
        if (rawData is Map && rawData.containsKey('data') && rawData['data'] is Map) {
          rawData = rawData['data'];
        }
        return ChildModel.fromJson(Map<String, dynamic>.from(rawData as Map));
      } else {
        throw ServerException(message: 'Gagal mengambil detail profil anak');
      }
    } on DioException catch (e) {
      throw ServerException(
        message: _extractErrorMessage(e, 'Gagal mengambil detail profil anak'),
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
