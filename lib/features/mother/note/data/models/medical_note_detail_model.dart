import 'package:nusagizi/core/utils/date_formatter.dart';
import 'package:nusagizi/features/mother/note/domain/entities/medical_note_detail_entity.dart';
import 'package:nusagizi/features/mother/note/data/models/daily_nutrition_target_model.dart';
import 'package:nusagizi/features/mother/note/data/models/food_ingredient_model.dart';

class MedicalNoteDetailModel extends MedicalNoteDetailEntity {
  const MedicalNoteDetailModel({
    required super.id,
    required super.createdAt,
    required super.childName,
    required super.doctorName,
    required super.strNumber,
    required super.periodStart,
    required super.periodEnd,
    required super.dailyNutritionTargets,
    required super.textures,
    super.priorityIngredients,
    super.priorityCookingMethods,
    super.prohibitions,
    super.spices,
    super.cookingMethods,
    super.sugarLimit,
    super.saltLimit,
    super.fluidLimit,
    required super.interventionGoal,
    required super.evaluationDate,
    required super.evaluationTarget,
  });

  factory MedicalNoteDetailModel.fromJson(Map<String, dynamic> json) {
    List<String> stringList(String key) =>
        (json[key] as List?)?.map((i) => i.toString()).toList() ?? [];

    List<String> restrictionList(String key) =>
        (json['restrictions'][key] as List?)
            ?.map((i) => i.toString())
            .toList() ??
        [];

    return MedicalNoteDetailModel(
      id: json['id'],
      createdAt: DateTime.parse(json['created_at']).toLocal(),
      childName: json['child_name'],
      doctorName: json['doctor_name'],
      strNumber: json['str_number'],
      periodStart: AppDateFormatter.parseDate(json['start_date']),
      periodEnd: AppDateFormatter.parseDate(json['end_date']),
      dailyNutritionTargets: (json['daily_nutrition_targets'] as List? ?? [])
          .map((i) => DailyNutritionTargetModel.fromJson(i))
          .toList(),
      textures: stringList('textures'),
      priorityIngredients: (json['priority_ingredients'] as List?)
          ?.map((i) => FoodIngredientModel.fromJson(i))
          .toList(),
      priorityCookingMethods: (json['priority_cooking_methods'] as List?)
          ?.map((i) => FoodIngredientModel.fromJson(i))
          .toList(),
      prohibitions: restrictionList('prohibitions'),
      spices: restrictionList('spices'),
      cookingMethods: restrictionList('cooking_methods'),
      sugarLimit: json['max_sugar'],
      saltLimit: json['max_sodium'],
      fluidLimit: json['max_liquid'],
      interventionGoal: json['primary_intervention_goal'],
      evaluationDate: AppDateFormatter.parseDate(json['evaluation_date']),
      evaluationTarget: json['evaluation_target'],
    );
  }
}
