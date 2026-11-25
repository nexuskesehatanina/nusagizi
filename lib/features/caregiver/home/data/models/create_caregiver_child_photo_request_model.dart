import 'package:intl/intl.dart';

class CreateCaregiverChildPhotoRequestModel {
  final String childId;
  final String url;
  final bool isReviewRequired;
  final String? photoDate;

  CreateCaregiverChildPhotoRequestModel({
    required this.childId,
    required this.url,
    this.isReviewRequired = true,
    this.photoDate,
  });

  Map<String, dynamic> toJson() {
    return {
      'url': url,
      'is_review_required': isReviewRequired,
      'photo_date':
          photoDate ?? DateFormat('dd-MM-yyyy').format(DateTime.now()),
    };
  }
}
