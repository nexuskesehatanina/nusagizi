import 'package:equatable/equatable.dart';
import 'package:nusagizi/features/mother/nutrition/domain/entities/shopping_item_entity.dart';

class DailyShopGroupEntity extends Equatable {
  final String reportId;
  final String childName;
  final List<ShoppingItemEntity> shoppingList;

  const DailyShopGroupEntity({
    required this.reportId,
    required this.childName,
    required this.shoppingList,
  });

  @override
  List<Object?> get props => [reportId, childName, shoppingList];
}
