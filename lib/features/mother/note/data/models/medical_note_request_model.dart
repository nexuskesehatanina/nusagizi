import 'package:equatable/equatable.dart';

class MedicalNoteRequestModel extends Equatable {
  final String childId;
  final String doctorName;
  final String strNumber;
  final String periodStart;
  final String periodEnd;
  final List<String> textures;
  final String interventionGoal;
  final String evaluationDate;
  final String evaluationTarget;
  final List<Map<String, dynamic>>? dailyNutritionTargets;
  final List<Map<String, dynamic>>? priorityIngredients;
  final List<Map<String, dynamic>>? priorityCookingMethods;
  final List<String>? prohibitions;
  final List<String>? spices;
  final List<String>? cookingMethods;
  final String? sugarLimit;
  final String? saltLimit;
  final int? fluidLimit;

  const MedicalNoteRequestModel({
    required this.childId,
    required this.doctorName,
    required this.strNumber,
    required this.periodStart,
    required this.periodEnd,
    required this.textures,
    required this.interventionGoal,
    required this.evaluationDate,
    required this.evaluationTarget,
    this.dailyNutritionTargets,
    this.priorityIngredients,
    this.priorityCookingMethods,
    this.prohibitions,
    this.spices,
    this.cookingMethods,
    this.sugarLimit,
    this.saltLimit,
    this.fluidLimit,
  });

  Map<String, dynamic> toJson() {
    final hasRestrictions =
        prohibitions != null || spices != null || cookingMethods != null;

    final restrictions = hasRestrictions
        ? {
            if (prohibitions != null) 'prohibitions': prohibitions,
            if (spices != null) 'spices': spices,
            if (cookingMethods != null) 'cooking_methods': cookingMethods,
          }
        : null;

    return {
      'child_id': childId,
      'doctor_name': doctorName,
      'str_number': strNumber,
      'start_date': periodStart,
      'end_date': periodEnd,
      'textures': textures,
      'primary_intervention_goal': interventionGoal,
      'evaluation_date': evaluationDate,
      'evaluation_target': evaluationTarget,
      if (dailyNutritionTargets != null)
        'daily_nutrition_targets': dailyNutritionTargets,
      if (priorityIngredients != null)
        'priority_ingredients': priorityIngredients,
      if (priorityCookingMethods != null)
        'priority_cooking_methods': priorityCookingMethods,
      if (restrictions != null) 'restrictions': restrictions,
      if (sugarLimit != null) 'max_sugar': sugarLimit,
      if (saltLimit != null) 'max_sodium': saltLimit,
      if (fluidLimit != null) 'max_liquid': fluidLimit,
    };
  }

  @override
  List<Object?> get props => [
    childId,
    doctorName,
    strNumber,
    periodStart,
    periodEnd,
    textures,
    interventionGoal,
    evaluationDate,
    evaluationTarget,
    dailyNutritionTargets,
    priorityIngredients,
    priorityCookingMethods,
    prohibitions,
    spices,
    cookingMethods,
    sugarLimit,
    saltLimit,
    fluidLimit,
  ];
}
