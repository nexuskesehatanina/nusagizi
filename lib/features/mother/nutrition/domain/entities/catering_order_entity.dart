import 'package:equatable/equatable.dart';

class CateringOrderEntity extends Equatable {
  final String parentName;
  final String childName;
  final String menuName;
  final int portionCount;
  final DateTime deliverySchedule;
  final String deliveryAddress;
  final String? additionalNotes;

  const CateringOrderEntity({
    required this.parentName,
    required this.childName,
    required this.menuName,
    required this.portionCount,
    required this.deliverySchedule,
    required this.deliveryAddress,
    this.additionalNotes,
  });

  @override
  List<Object?> get props => [
        parentName,
        childName,
        menuName,
        portionCount,
        deliverySchedule,
        deliveryAddress,
        additionalNotes,
      ];
}
