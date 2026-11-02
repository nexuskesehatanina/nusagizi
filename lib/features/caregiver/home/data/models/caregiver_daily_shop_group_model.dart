import 'package:nusagizi/features/caregiver/home/domain/entities/caregiver_daily_shop_group_entity.dart';
import 'package:nusagizi/features/caregiver/home/data/models/caregiver_shopping_item_model.dart';

class CaregiverDailyShopGroupModel extends CaregiverDailyShopGroupEntity {
  const CaregiverDailyShopGroupModel({
    required super.reportId,
    required super.childName,
    required super.shoppingList,
  });

  factory CaregiverDailyShopGroupModel.fromJson(Map<String, dynamic> json) {
    return CaregiverDailyShopGroupModel(
      reportId: json['report_id'] as String? ?? '',
      childName: json['child_name'] as String? ?? '',
      shoppingList: (json['shopping_list'] as List<dynamic>? ?? const [])
          .map(
            (item) => CaregiverShoppingItemModel.fromJson(
              item as Map<String, dynamic>,
              defaultChildName: json['child_name'] as String? ?? '',
            ),
          )
          .toList(),
    );
  }
}
