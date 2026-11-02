import 'dart:async';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:nusagizi/features/mother/profile/domain/entities/alarm_entity.dart';
import 'package:nusagizi/features/mother/profile/domain/usecases/get_alarms_usecase.dart';
import 'package:nusagizi/features/mother/profile/domain/usecases/toggle_alarm_usecase.dart';
import 'package:nusagizi/features/caregiver/profile/presentation/cubit/caregiver_alarm_state.dart';

class CaregiverAlarmCubit extends Cubit<CaregiverAlarmState> {
  final GetAlarmsUseCase getAlarmsUseCase;
  final ToggleAlarmUseCase toggleAlarmUseCase;

  CaregiverAlarmCubit({
    required this.getAlarmsUseCase,
    required this.toggleAlarmUseCase,
  }) : super(CaregiverAlarmInitial());

  Timer? _syncDebounceTimer;
  final Set<String> _pendingMealTimes = {};

  Future<void> fetchAlarms() async {
    emit(CaregiverAlarmLoading());
    final result = await getAlarmsUseCase();
    result.fold(
      (failure) => emit(CaregiverAlarmError(failure.message)),
      (alarms) => emit(CaregiverAlarmLoaded(alarms)),
    );
  }

  void toggleAlarm(String mealTime) {
    if (state is! CaregiverAlarmLoaded) return;
    final currentState = state as CaregiverAlarmLoaded;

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

    emit(CaregiverAlarmLoaded(updatedAlarms));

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
