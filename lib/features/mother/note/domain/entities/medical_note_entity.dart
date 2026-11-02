import 'package:equatable/equatable.dart';

class MedicalNoteEntity extends Equatable {
  final String id;
  final String childName;
  final DateTime periodStart;
  final DateTime periodEnd;
  final String evaluationTarget;
  final int prohibitionCount;
  final int spiceCount;
  final int cookingMethodCount;
  final DateTime createdAt;

  const MedicalNoteEntity({
    required this.id,
    required this.childName,
    required this.periodStart,
    required this.periodEnd,
    required this.evaluationTarget,
    required this.prohibitionCount,
    required this.spiceCount,
    required this.cookingMethodCount,
    required this.createdAt,
  });

  @override
  List<Object> get props => [
    id,
    childName,
    periodStart,
    periodEnd,
    evaluationTarget,
    prohibitionCount,
    spiceCount,
    cookingMethodCount,
    createdAt,
  ];
}
