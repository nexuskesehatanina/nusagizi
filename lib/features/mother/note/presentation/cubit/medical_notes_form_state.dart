import 'package:equatable/equatable.dart';
import 'package:nusagizi/features/mother/home/domain/entities/child_header_entity.dart';
import 'package:nusagizi/features/mother/note/domain/entities/priority_item_entity.dart';

class MedicalNoteFormState extends Equatable {
  final ChildHeaderEntity? selectedChild;

  // Section 1 - Required
  final String doctorName;
  final String strNumber;

  // Section 2 - Required (nullable di form untuk user input)
  final DateTime? periodStart;
  final DateTime? periodEnd;
  final List<String> textures;

  // Daily nutrition (untuk form)
  final double calories;
  final double protein;
  final double fat;
  final double carbs;

  // Section 3 - Optional
  final List<PriorityItemEntity> priorityIngredients;
  final List<PriorityItemEntity> priorityCookingMethods;

  // Section 4 - Optional
  final List<String> prohibitions;
  final List<String> spices;
  final List<String> cookingMethods;

  // Section 5
  final String? sugarLimit;
  final String? saltLimit;
  final int? fluidLimit;
  final String interventionGoal;
  final DateTime? evaluationDate;
  final String evaluationTarget;

  const MedicalNoteFormState({
    this.selectedChild,
    this.doctorName = '',
    this.strNumber = '',
    this.periodStart,
    this.periodEnd,
    this.textures = const [],
    this.calories = 0.0,
    this.protein = 0.0,
    this.fat = 0.0,
    this.carbs = 0.0,
    this.priorityIngredients = const [],
    this.priorityCookingMethods = const [],
    this.prohibitions = const [],
    this.spices = const [],
    this.cookingMethods = const [],
    this.sugarLimit,
    this.saltLimit,
    this.fluidLimit,
    this.interventionGoal = '',
    this.evaluationDate,
    this.evaluationTarget = '',
  });

  MedicalNoteFormState copyWith({
    ChildHeaderEntity? selectedChild,
    String? doctorName,
    String? strNumber,
    DateTime? periodStart,
    DateTime? periodEnd,
    List<String>? textures,
    double? calories,
    double? protein,
    double? fat,
    double? carbs,
    List<PriorityItemEntity>? priorityIngredients,
    List<PriorityItemEntity>? priorityCookingMethods,
    List<String>? prohibitions,
    List<String>? spices,
    List<String>? cookingMethods,
    String? sugarLimit,
    String? saltLimit,
    int? fluidLimit,
    String? interventionGoal,
    DateTime? evaluationDate,
    String? evaluationTarget,
  }) {
    return MedicalNoteFormState(
      selectedChild: selectedChild ?? this.selectedChild,
      doctorName: doctorName ?? this.doctorName,
      strNumber: strNumber ?? this.strNumber,
      periodStart: periodStart ?? this.periodStart,
      periodEnd: periodEnd ?? this.periodEnd,
      textures: textures ?? this.textures,
      calories: calories ?? this.calories,
      protein: protein ?? this.protein,
      fat: fat ?? this.fat,
      carbs: carbs ?? this.carbs,
      priorityIngredients: priorityIngredients ?? this.priorityIngredients,
      priorityCookingMethods:
          priorityCookingMethods ?? this.priorityCookingMethods,
      prohibitions: prohibitions ?? this.prohibitions,
      spices: spices ?? this.spices,
      cookingMethods: cookingMethods ?? this.cookingMethods,
      sugarLimit: sugarLimit ?? this.sugarLimit,
      saltLimit: saltLimit ?? this.saltLimit,
      fluidLimit: fluidLimit ?? this.fluidLimit,
      interventionGoal: interventionGoal ?? this.interventionGoal,
      evaluationDate: evaluationDate ?? this.evaluationDate,
      evaluationTarget: evaluationTarget ?? this.evaluationTarget,
    );
  }

  @override
  List<Object?> get props => [
    selectedChild,
    doctorName,
    strNumber,
    periodStart,
    periodEnd,
    textures,
    calories,
    protein,
    fat,
    carbs,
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
