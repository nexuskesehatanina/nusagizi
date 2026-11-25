import 'dart:io';
import 'package:dio/dio.dart';
import 'package:nusagizi/core/error/exceptions.dart';
import 'package:nusagizi/core/services/image_upload/domain/repositories/image_upload_repository.dart';

abstract class ImageStorageService {
  Future<void> putFile({
    required String uploadUrl,
    required File file,
    required String contentType,
    UploadProgressCallback? onProgress,
  });
}

class ImageStorageServiceImpl implements ImageStorageService {
  final Dio storageDio;

  ImageStorageServiceImpl({required this.storageDio});

  @override
  Future<void> putFile({
    required String uploadUrl,
    required File file,
    required String contentType,
    UploadProgressCallback? onProgress,
  }) async {
    try {
      final fileLength = await file.length();

      final response = await storageDio.put(
        uploadUrl,
        data: file.openRead(),
        options: Options(
          headers: {
            Headers.contentLengthHeader: fileLength,
            'Content-Type': contentType,
          },
        ),
        onSendProgress: onProgress,
      );

      // Presigned PUT biasanya berhasil dengan 200 atau 204 tanpa body respons.
      if (response.statusCode != 200 &&
          response.statusCode != 201 &&
          response.statusCode != 204) {
        throw ServerException(
          message:
              'Upload foto gagal. Server storage mengembalikan status '
              '${response.statusCode ?? 'tidak diketahui'}.',
        );
      }
    } on DioException catch (e) {
      final statusCode = e.response?.statusCode;
      final data = e.response?.data;
      String message;

      if (data is Map) {
        final error = data['error'];
        if (error is Map && error['message'] is String) {
          message = error['message'] as String;
        } else if (error is String) {
          message = error;
        } else if (data['message'] is String) {
          message = data['message'] as String;
        } else {
          message =
              'Upload foto gagal${statusCode == null ? '' : ' (HTTP $statusCode)'}. '
              'Respons server tidak dikenali.';
        }
      } else if (data is String && data.trim().isNotEmpty) {
        message =
            'Upload foto gagal${statusCode == null ? '' : ' (HTTP $statusCode)'}. ';
      } else {
        message =
            'Upload foto gagal${statusCode == null ? '' : ' (HTTP $statusCode)'}. '
            'Periksa koneksi internet atau URL upload.';
      }

      throw ServerException(message: message);
    } catch (e) {
      throw ServerException(message: 'Upload foto gagal: $e');
    }
  }
}
