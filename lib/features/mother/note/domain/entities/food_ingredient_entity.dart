import 'package:equatable/equatable.dart';

class FoodIngredientEntity extends Equatable {
  final String id;
  final String name;
  final String frequency;

  const FoodIngredientEntity({
    required this.id,
    required this.name,
    required this.frequency,
  });

  @override
  List<Object?> get props => [id, name, frequency];
}
