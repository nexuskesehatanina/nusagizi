import 'package:equatable/equatable.dart';
import 'package:nusagizi/features/caregiver/home/domain/entities/caregiver_shopping_item_entity.dart';

class CaregiverDailyShopGroupEntity extends Equatable {
  final String reportId;
  final String childName;
  final List<CaregiverShoppingItemEntity> shoppingList;

  const CaregiverDailyShopGroupEntity({
    required this.reportId,
    required this.childName,
    required this.shoppingList,
  });

  @override
  List<Object?> get props => [reportId, childName, shoppingList];
}
