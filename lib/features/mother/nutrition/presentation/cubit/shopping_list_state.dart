import 'package:equatable/equatable.dart';
import 'package:nusagizi/features/mother/nutrition/domain/entities/daily_shop_group_entity.dart';

abstract class ShoppingListState extends Equatable {
  const ShoppingListState();

  @override
  List<Object?> get props => [];
}

class ShoppingListInitial extends ShoppingListState {}

class ShoppingListLoading extends ShoppingListState {}

class ShoppingListLoaded extends ShoppingListState {
  final List<DailyShopGroupEntity> groups;
  final Map<String, bool> checkedMap;

  // Using a separate map for swap loading state so we don't rebuild the entire UI awkwardly
  // key: recipeId_slot, value: true if loading
  final Map<String, bool> swapLoadingMap;
  final String? swapErrorMessage;

  const ShoppingListLoaded({
    required this.groups,
    required this.checkedMap,
    this.swapLoadingMap = const {},
    this.swapErrorMessage,
  });

  ShoppingListLoaded copyWith({
    List<DailyShopGroupEntity>? groups,
    Map<String, bool>? checkedMap,
    Map<String, bool>? swapLoadingMap,
    String? swapErrorMessage,
    bool clearSwapError = false,
  }) {
    return ShoppingListLoaded(
      groups: groups ?? this.groups,
      checkedMap: checkedMap ?? this.checkedMap,
      swapLoadingMap: swapLoadingMap ?? this.swapLoadingMap,
      swapErrorMessage: clearSwapError
          ? null
          : swapErrorMessage ?? this.swapErrorMessage,
    );
  }

  @override
  List<Object?> get props => [
    groups,
    checkedMap,
    swapLoadingMap,
    swapErrorMessage,
  ];
}

class ShoppingListError extends ShoppingListState {
  final String message;

  const ShoppingListError(this.message);

  @override
  List<Object?> get props => [message];
}
