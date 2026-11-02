import 'package:equatable/equatable.dart';

class CaregiverSwapIngredientRequestEntity extends Equatable {
  final String reportId;
  final String recipeId;
  final String slot;
  final int priority;

  const CaregiverSwapIngredientRequestEntity({
    required this.reportId,
    required this.recipeId,
    required this.slot,
    required this.priority,
  });

  @override
  List<Object?> get props => [reportId, recipeId, slot, priority];
}
