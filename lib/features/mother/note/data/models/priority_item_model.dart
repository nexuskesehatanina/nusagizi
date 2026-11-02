import 'package:nusagizi/features/mother/note/domain/entities/priority_item_entity.dart';

class PriorityItemModel extends PriorityItemEntity {
  const PriorityItemModel({
    required super.id,
    required super.name,
    required super.quantity,
  });

  factory PriorityItemModel.fromJson(Map<String, dynamic> json) {
    return PriorityItemModel(
      id: json['id'] as String? ?? '',
      name: json['name'] as String? ?? '',
      quantity: (json['quantity'] as num?)?.toInt() ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {'id': id, 'name': name, 'quantity': quantity};
  }
}
