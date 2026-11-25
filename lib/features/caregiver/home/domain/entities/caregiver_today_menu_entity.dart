import 'package:equatable/equatable.dart';
import 'package:nusagizi/features/mother/nutrition/domain/entities/daily_menu_entity.dart';
import 'package:nusagizi/features/mother/nutrition/domain/entities/nutrition_today_entity.dart';

class CaregiverTodayMenuEntity extends Equatable {
  final int? ageMonths;
  final String? menuStatus;
  final String? message;
  final DailyMenuEntity? menu;
  final List<NutritionTodayShoppingItem> shoppingList;

  const CaregiverTodayMenuEntity({
    this.ageMonths,
    this.menuStatus,
    this.message,
    this.menu,
    required this.shoppingList,
  });

  @override
  List<Object?> get props => [
    ageMonths,
    menuStatus,
    message,
    menu,
    shoppingList,
  ];
}
