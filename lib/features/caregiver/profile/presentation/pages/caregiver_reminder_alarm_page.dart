import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:nusagizi/core/utils/alarm_ui_helper.dart';
import 'package:nusagizi/core/widgets/headers/header_basic.dart';
import 'package:nusagizi/features/mother/profile/presentation/widgets/reminder_tile.dart';
import 'package:nusagizi/features/caregiver/profile/presentation/cubit/caregiver_alarm_cubit.dart';
import 'package:nusagizi/features/caregiver/profile/presentation/cubit/caregiver_alarm_state.dart';

class CaregiverReminderAlarmPage extends StatefulWidget {
  const CaregiverReminderAlarmPage({super.key});

  @override
  State<CaregiverReminderAlarmPage> createState() =>
      _CaregiverReminderAlarmPageState();
}

class _CaregiverReminderAlarmPageState
    extends State<CaregiverReminderAlarmPage> {
  @override
  void initState() {
    super.initState();
    context.read<CaregiverAlarmCubit>().fetchAlarms();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFAFAFA),
      appBar: const HeaderBasic(
        title: "Jadwal & Pengingat",
        backgroundColor: Color(0xFFFAFAFA),
      ),
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 24.w),
          child: Column(
            children: [
              SizedBox(height: 16.h),
              Expanded(
                child: BlocConsumer<CaregiverAlarmCubit, CaregiverAlarmState>(
                  listener: (context, state) {
                    if (state is CaregiverAlarmError) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(state.message),
                          backgroundColor: Colors.red,
                        ),
                      );
                    }
                  },
                  builder: (context, state) {
                    if (state is CaregiverAlarmLoading) {
                      return const Center(child: CircularProgressIndicator());
                    }

                    if (state is CaregiverAlarmError) {
                      return Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              Icons.error_outline,
                              size: 48.r,
                              color: Colors.red,
                            ),
                            SizedBox(height: 12.h),
                            Text(
                              state.message,
                              textAlign: TextAlign.center,
                              style: TextStyle(fontSize: 14.sp),
                            ),
                            SizedBox(height: 16.h),
                            ElevatedButton(
                              onPressed: () {
                                context
                                    .read<CaregiverAlarmCubit>()
                                    .fetchAlarms();
                              },
                              child: const Text('Coba Lagi'),
                            ),
                          ],
                        ),
                      );
                    }

                    if (state is CaregiverAlarmLoaded) {
                      final alarms = state.alarms;
                      if (alarms.isEmpty) {
                        return const Center(child: Text("Belum ada pengingat"));
                      }

                      return ListView.builder(
                        itemCount: alarms.length,
                        itemBuilder: (context, index) {
                          final alarm = alarms[index];
                          final visuals = AlarmUiHelper.getVisuals(
                            alarm.mealTime,
                            alarm.title,
                          );
                          return ReminderTile(
                            icon: visuals.$1,
                            iconColor: visuals.$2,
                            bgColor: visuals.$3,
                            title: alarm.title,
                            time: alarm.time,
                            isSwitchedOn: alarm.isActive,
                            isFirst: index == 0,
                            isLast: index == alarms.length - 1,
                            onChanged: (_) {
                              context.read<CaregiverAlarmCubit>().toggleAlarm(
                                alarm.mealTime,
                              );
                            },
                          );
                        },
                      );
                    }

                    return const SizedBox.shrink();
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
