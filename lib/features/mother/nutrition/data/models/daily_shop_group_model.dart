import 'package:nusagizi/features/mother/nutrition/domain/entities/daily_shop_group_entity.dart';
import 'package:nusagizi/features/mother/nutrition/data/models/shopping_item_model.dart';

class DailyShopGroupModel extends DailyShopGroupEntity {
  const DailyShopGroupModel({
    required super.reportId,
    required super.childName,
    required super.shoppingList,
  });

  factory DailyShopGroupModel.fromJson(Map<String, dynamic> json) {
    return DailyShopGroupModel(
      reportId: json['report_id'] as String? ?? '',
      childName: json['child_name'] as String? ?? '',
      shoppingList: (json['shopping_list'] as List<dynamic>? ?? const [])
          .map(
            (item) => ShoppingItemModel.fromJson(
              item as Map<String, dynamic>,
              defaultChildName: json['child_name'] as String? ?? '',
            ),
          )
          .toList(),
    );
  }
}
