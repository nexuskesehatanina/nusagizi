import 'package:nusagizi/features/mother/note/domain/entities/food_ingredient_entity.dart';

class FoodIngredientModel extends FoodIngredientEntity {
  const FoodIngredientModel({
    required super.id,
    required super.name,
    required super.frequency,
  });

  factory FoodIngredientModel.fromJson(Map<String, dynamic> json) {
    return FoodIngredientModel(
      id: json['id'] ?? '',
      name: json['item_name'] ?? '',
      frequency: json['quantity']?.toString() ?? '0',
    );
  }

  Map<String, dynamic> toJson() {
    return {'id': id, 'name': name, 'frequency': frequency};
  }
}
