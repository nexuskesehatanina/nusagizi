import 'package:equatable/equatable.dart';

class PriorityItemEntity extends Equatable {
  final String id;
  final String name;
  final int quantity;

  const PriorityItemEntity({
    required this.id,
    required this.name,
    required this.quantity,
  });

  PriorityItemEntity copyWith({
    String? id,
    String? name,
    int? quantity,
    String? unit,
  }) {
    return PriorityItemEntity(
      id: id ?? this.id,
      name: name ?? this.name,
      quantity: quantity ?? this.quantity,
    );
  }

  @override
  List<Object?> get props => [id, name, quantity];
}
