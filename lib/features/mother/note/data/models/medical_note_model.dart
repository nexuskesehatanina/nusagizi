import 'package:nusagizi/core/utils/date_formatter.dart';
import 'package:nusagizi/features/mother/note/domain/entities/medical_note_entity.dart';

class MedicalNoteModel extends MedicalNoteEntity {
  const MedicalNoteModel({
    required super.id,
    required super.childName,
    required super.periodStart,
    required super.periodEnd,
    required super.evaluationTarget,
    required super.prohibitionCount,
    required super.spiceCount,
    required super.cookingMethodCount,
    required super.createdAt,
  });

  factory MedicalNoteModel.fromJson(Map<String, dynamic> json) {
    return MedicalNoteModel(
      id: json['id'],
      childName: json['child_name'],
      periodStart: AppDateFormatter.parseDate(json['start_date']),
      periodEnd: AppDateFormatter.parseDate(json['end_date']),
      evaluationTarget: json['evaluation_target'],
      prohibitionCount: json['restrictions']['prohibition_count'] ?? 0,
      spiceCount: json['restrictions']['spice_count'] ?? 0,
      cookingMethodCount: json['restrictions']['cooking_method_count'] ?? 0,
      createdAt: DateTime.parse(json['created_at']).toLocal(),
    );
  }
}
