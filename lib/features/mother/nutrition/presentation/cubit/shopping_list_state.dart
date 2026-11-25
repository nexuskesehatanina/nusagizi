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
  final bool isSwapSuccess;
  final String? swappedChildName;

  const ShoppingListLoaded({
    required this.groups,
    required this.checkedMap,
    this.swapLoadingMap = const {},
    this.swapErrorMessage,
    this.isSwapSuccess = false,
    this.swappedChildName,
  });

  ShoppingListLoaded copyWith({
    List<DailyShopGroupEntity>? groups,
    Map<String, bool>? checkedMap,
    Map<String, bool>? swapLoadingMap,
    String? swapErrorMessage,
    bool clearSwapError = false,
    bool isSwapSuccess = false,
    String? swappedChildName,
  }) {
    return ShoppingListLoaded(
      groups: groups ?? this.groups,
      checkedMap: checkedMap ?? this.checkedMap,
      swapLoadingMap: swapLoadingMap ?? this.swapLoadingMap,
      swapErrorMessage: clearSwapError
          ? null
          : swapErrorMessage ?? this.swapErrorMessage,
      isSwapSuccess: isSwapSuccess,
      swappedChildName: swappedChildName ?? this.swappedChildName,
    );
  }

  @override
  List<Object?> get props => [
    groups,
    checkedMap,
    swapLoadingMap,
    swapErrorMessage,
    isSwapSuccess,
    swappedChildName,
  ];
}

class ShoppingListError extends ShoppingListState {
  final String message;

  const ShoppingListError(this.message);

  @override
  List<Object?> get props => [message];
}
