import 'package:equatable/equatable.dart';
import 'package:nusagizi/features/mother/nutrition/domain/entities/daily_menu_entity.dart';

abstract class DailyMenuState extends Equatable {
  const DailyMenuState();

  @override
  List<Object?> get props => [];
}

class DailyMenuInitial extends DailyMenuState {}

class DailyMenuLoading extends DailyMenuState {}

class DailyMenuLoaded extends DailyMenuState {
  final DailyMenuEntity menu;
  final bool canSkipDay;

  const DailyMenuLoaded(this.menu, {this.canSkipDay = true});

  @override
  List<Object?> get props => [menu, canSkipDay];
}

class DailyMenuError extends DailyMenuState {
  final String message;

  const DailyMenuError(this.message);

  @override
  List<Object?> get props => [message];
}
