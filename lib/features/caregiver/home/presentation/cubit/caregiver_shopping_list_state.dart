import 'package:equatable/equatable.dart';
import 'package:nusagizi/features/caregiver/home/domain/entities/caregiver_daily_shop_group_entity.dart';

abstract class CaregiverShoppingListState extends Equatable {
  const CaregiverShoppingListState();

  @override
  List<Object?> get props => [];
}

class CaregiverShoppingListInitial extends CaregiverShoppingListState {}

class CaregiverShoppingListLoading extends CaregiverShoppingListState {}

class CaregiverShoppingListLoaded extends CaregiverShoppingListState {
  final List<CaregiverDailyShopGroupEntity> groups;
  final Map<String, bool> checkedMap;

  // Using a separate map for swap loading state so we don't rebuild the entire UI awkwardly
  // key: recipeId_slot, value: true if loading
  final Map<String, bool> swapLoadingMap;
  final String? swapErrorMessage;

  const CaregiverShoppingListLoaded({
    required this.groups,
    required this.checkedMap,
    this.swapLoadingMap = const {},
    this.swapErrorMessage,
  });

  CaregiverShoppingListLoaded copyWith({
    List<CaregiverDailyShopGroupEntity>? groups,
    Map<String, bool>? checkedMap,
    Map<String, bool>? swapLoadingMap,
    String? swapErrorMessage,
    bool clearSwapError = false,
  }) {
    return CaregiverShoppingListLoaded(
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

class CaregiverShoppingListError extends CaregiverShoppingListState {
  final String message;

  const CaregiverShoppingListError(this.message);

  @override
  List<Object?> get props => [message];
}
