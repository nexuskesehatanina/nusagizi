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

  final Map<String, bool> swapLoadingMap;
  final String? swapErrorMessage;
  final bool isSwapSuccess;
  final String? swappedChildName;

  const CaregiverShoppingListLoaded({
    required this.groups,
    required this.checkedMap,
    this.swapLoadingMap = const {},
    this.swapErrorMessage,
    this.isSwapSuccess = false,
    this.swappedChildName,
  });

  CaregiverShoppingListLoaded copyWith({
    List<CaregiverDailyShopGroupEntity>? groups,
    Map<String, bool>? checkedMap,
    Map<String, bool>? swapLoadingMap,
    String? swapErrorMessage,
    bool clearSwapError = false,
    bool isSwapSuccess = false,
    String? swappedChildName,
  }) {
    return CaregiverShoppingListLoaded(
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

class CaregiverShoppingListError extends CaregiverShoppingListState {
  final String message;

  const CaregiverShoppingListError(this.message);

  @override
  List<Object?> get props => [message];
}
