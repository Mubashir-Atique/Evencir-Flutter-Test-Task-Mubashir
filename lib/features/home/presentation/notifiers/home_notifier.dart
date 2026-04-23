import 'dart:async';

import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:intl/intl.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'home_notifier.freezed.dart';
part 'home_notifier.g.dart';

enum WorkoutType { armDay, legDay, chestDay, backDay, rest }

class WeekDay {
  const WeekDay({
    required this.date,
    required this.workoutType,
  });

  final DateTime date;
  final WorkoutType workoutType;

  bool get hasArmDay   => workoutType == WorkoutType.armDay;
  bool get hasLegDay   => workoutType == WorkoutType.legDay;
  bool get hasChestDay => workoutType == WorkoutType.chestDay;
  bool get hasBackDay  => workoutType == WorkoutType.backDay;
}

@freezed
abstract class HomeState with _$HomeState {
  const factory HomeState({
    required DateTime selectedDate,
    required List<WeekDay> weekDays,
    required int totalWeeks,
    required bool showWaterToast,
    required bool isDaytime,
  }) = _HomeState;

  const HomeState._();
  int get currentWeekNumber =>
      (((selectedDate.day - 1) ~/ 7) + 1).clamp(1, totalWeeks);
  String get formattedToday {
    final now = DateTime.now();
    final isToday = selectedDate.year == now.year &&
        selectedDate.month == now.month &&
        selectedDate.day == now.day;
    final pattern = isToday ? "'Today,' d MMM yyyy" : 'EEEE, d MMM yyyy';
    return DateFormat(pattern).format(selectedDate);
  }
}

@riverpod
class HomeNotifier extends _$HomeNotifier {
  Timer? _timer;

  @override
  HomeState build() {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    _timer = Timer.periodic(const Duration(minutes: 1), (_) {
      state = state.copyWith(isDaytime: _checkIsDaytime());
    });
    ref.onDispose(() => _timer?.cancel());

    return HomeState(
      selectedDate: today,
      weekDays: _buildWeekDays(today),
      totalWeeks: 4,
      showWaterToast: true,
      isDaytime: _checkIsDaytime(),
    );
  }

  static bool _checkIsDaytime() {
    final hour = DateTime.now().hour;
    return hour >= 6 && hour < 20;
  }
  static WorkoutType _workoutForWeekday(int weekday) {
    switch (weekday) {
      case 1: return WorkoutType.armDay;
      case 2: return WorkoutType.legDay;
      case 3: return WorkoutType.armDay;
      case 5: return WorkoutType.legDay;
      case 6: return WorkoutType.armDay;
      default: return WorkoutType.rest;
    }
  }

  List<WeekDay> _buildWeekDays(DateTime selected) {
    final monday = selected.subtract(Duration(days: selected.weekday - 1));
    return List.generate(7, (i) {
      final d = monday.add(Duration(days: i));
      return WeekDay(
        date: d,
        workoutType: _workoutForWeekday(d.weekday),
      );
    });
  }

  void selectDate(DateTime date) {
    state = state.copyWith(
      selectedDate: date,
      weekDays: _buildWeekDays(date),
    );
  }

  void dismissToast() {
    state = state.copyWith(showWaterToast: false);
  }
}
