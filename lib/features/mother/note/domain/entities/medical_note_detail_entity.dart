import 'package:equatable/equatable.dart';
import 'package:nusagizi/features/mother/note/domain/entities/daily_nutrition_target_entity.dart';
import 'package:nusagizi/features/mother/note/domain/entities/food_ingredient_entity.dart';

class MedicalNoteDetailEntity extends Equatable {
  final String id;
  final DateTime createdAt;
  final String childName;

  final String doctorName;
  final String strNumber;

  final DateTime periodStart;
  final DateTime periodEnd;
  final List<DailyNutritionTargetEntity> dailyNutritionTargets;
  final List<String> textures;

  final List<FoodIngredientEntity>? priorityIngredients;
  final List<FoodIngredientEntity>? priorityCookingMethods;

  final List<String>? prohibitions;
  final List<String>? spices;
  final List<String>? cookingMethods;

  final String? sugarLimit;
  final String? saltLimit;
  final int? fluidLimit;
  final String interventionGoal;
  final DateTime evaluationDate;
  final String evaluationTarget;

  const MedicalNoteDetailEntity({
    required this.id,
    required this.createdAt,
    required this.childName,
    required this.doctorName,
    required this.strNumber,
    required this.periodStart,
    required this.periodEnd,
    this.dailyNutritionTargets = const [],
    required this.textures,
    this.priorityIngredients,
    this.priorityCookingMethods,
    this.prohibitions,
    this.spices,
    this.cookingMethods,
    this.sugarLimit,
    this.saltLimit,
    this.fluidLimit,
    required this.interventionGoal,
    required this.evaluationDate,
    required this.evaluationTarget,
  });

  @override
  List<Object?> get props => [
    id,
    createdAt,
    childName,
    doctorName,
    strNumber,
    periodStart,
    periodEnd,
    dailyNutritionTargets,
    textures,
    priorityIngredients,
    priorityCookingMethods,
    prohibitions,
    spices,
    cookingMethods,
    sugarLimit,
    saltLimit,
    fluidLimit,
    interventionGoal,
    evaluationDate,
    evaluationTarget,
  ];
}
