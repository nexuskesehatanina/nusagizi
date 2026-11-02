import 'dart:async';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:nusagizi/features/mother/profile/domain/entities/alarm_entity.dart';
import 'package:nusagizi/features/mother/profile/domain/usecases/get_alarms_usecase.dart';
import 'package:nusagizi/features/mother/profile/domain/usecases/toggle_alarm_usecase.dart';
import 'package:nusagizi/features/mother/profile/presentation/cubit/alarm_state.dart';

class AlarmCubit extends Cubit<AlarmState> {
  final GetAlarmsUseCase getAlarmsUseCase;
  final ToggleAlarmUseCase toggleAlarmUseCase;

  AlarmCubit({required this.getAlarmsUseCase, required this.toggleAlarmUseCase})
    : super(AlarmInitial());

  Timer? _syncDebounceTimer;
  final Set<String> _pendingMealTimes = {};

  Future<void> fetchAlarms() async {
    emit(AlarmLoading());
    final result = await getAlarmsUseCase();
    result.fold(
      (failure) => emit(AlarmError(failure.message)),
      (alarms) => emit(AlarmLoaded(alarms)),
    );
  }

  void toggleAlarm(String mealTime) {
    if (state is! AlarmLoaded) return;
    final currentState = state as AlarmLoaded;

    // 1. Optimistic update
    final updatedAlarms = currentState.alarms.map((alarm) {
      if (alarm.mealTime == mealTime) {
        return AlarmEntity(
          mealTime: alarm.mealTime,
          title: alarm.title,
          time: alarm.time,
          isActive: !alarm.isActive,
        );
      }
      return alarm;
    }).toList();

    emit(AlarmLoaded(updatedAlarms));

    // 2. Track pending toggle (cancel jika diklik 2x kembali ke awal)
    if (_pendingMealTimes.contains(mealTime)) {
      _pendingMealTimes.remove(mealTime);
    } else {
      _pendingMealTimes.add(mealTime);
    }

    // 3. Reset debounce timer
    _syncDebounceTimer?.cancel();
    _syncDebounceTimer = Timer(
      const Duration(milliseconds: 500),
      _syncToServer,
    );
  }

  Future<void> _syncToServer() async {
    if (_pendingMealTimes.isEmpty) return;

    final mealTimesToSync = Set<String>.from(_pendingMealTimes);
    _pendingMealTimes.clear();

    for (final mealTime in mealTimesToSync) {
      await toggleAlarmUseCase(mealTime);
    }
  }

  @override
  Future<void> close() {
    // Jalankan sync segera jika pengguna keluar sebelum debounce selesai
    if (_syncDebounceTimer != null && _syncDebounceTimer!.isActive) {
      _syncDebounceTimer!.cancel();
      _syncToServer();
    }
    return super.close();
  }
}
