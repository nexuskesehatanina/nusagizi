import 'package:dio/dio.dart';
import 'package:nusagizi/core/error/exceptions.dart';
import 'package:nusagizi/features/mother/profile/data/models/alarm_model.dart';

abstract class AlarmRemoteDataSource {
  Future<List<AlarmModel>> getAlarms();
  Future<AlarmModel> toggleAlarm(String mealTime);
}

class AlarmRemoteDataSourceImpl implements AlarmRemoteDataSource {
  final Dio dio;

  AlarmRemoteDataSourceImpl({required this.dio});

  @override
  Future<List<AlarmModel>> getAlarms() async {
    try {
      final response = await dio.get('/profile/alarms');
      if (response.statusCode == 200) {
        final List<dynamic> data = response.data as List<dynamic>;
        return data
            .map((item) => AlarmModel.fromJson(item as Map<String, dynamic>))
            .toList();
      } else {
        throw ServerException(message: 'Gagal mengambil jadwal alarm');
      }
    } on DioException catch (e) {
      throw ServerException(
        message: _extractErrorMessage(
          e,
          'Terjadi kesalahan saat memuat jadwal alarm',
        ),
      );
    } catch (e) {
      throw ServerException(message: e.toString());
    }
  }

  @override
  Future<AlarmModel> toggleAlarm(String mealTime) async {
    try {
      final response = await dio.patch('/profile/alarms/$mealTime');
      if (response.statusCode == 200) {
        return AlarmModel.fromJson(response.data as Map<String, dynamic>);
      } else {
        throw ServerException(message: 'Gagal mengubah status alarm');
      }
    } on DioException catch (e) {
      throw ServerException(
        message: _extractErrorMessage(
          e,
          'Terjadi kesalahan saat mengubah status alarm',
        ),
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
