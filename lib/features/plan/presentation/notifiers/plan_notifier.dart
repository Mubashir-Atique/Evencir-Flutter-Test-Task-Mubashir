import 'package:flutter/material.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'plan_notifier.g.dart';

final class PlanWorkout {
  const PlanWorkout({
    required this.id,
    required this.type,
    required this.name,
    required this.duration,
    required this.accentColor,
    this.iconAsset,
  });

  final String id;
  final String type;
  final String name;
  final String duration;
  final Color accentColor;
  final String? iconAsset;
}

final class DragSession {
  const DragSession({
    required this.workout,
    required this.originalDate,
    required this.currentDate,
  });

  final PlanWorkout workout;
  final DateTime originalDate;
  final DateTime currentDate;

  DragSession copyWith({DateTime? currentDate}) => DragSession(
        workout: workout,
        originalDate: originalDate,
        currentDate: currentDate ?? this.currentDate,
      );
}

final class PlanState {
  const PlanState({
    required this.schedule,
    required this.dragging,
  });

  final Map<String, PlanWorkout> schedule;
  final DragSession? dragging;

  PlanState copyWith({
    Map<String, PlanWorkout>? schedule,
    Object? dragging = _sentinel,
  }) =>
      PlanState(
        schedule: schedule ?? this.schedule,
        dragging: dragging == _sentinel ? this.dragging : dragging as DragSession?,
      );

  static const _sentinel = Object();
}

@riverpod
class PlanNotifier extends _$PlanNotifier {
  @override
  PlanState build() => const PlanState(schedule: {}, dragging: null);

  String _keyFor(DateTime d) => '${d.year}-${d.month}-${d.day}';

  void initSchedule(Map<String, PlanWorkout> initial) {
    state = state.copyWith(schedule: Map.of(initial));
  }

  void startDrag(DateTime fromDate, PlanWorkout workout) {
    state = state.copyWith(
      dragging: DragSession(
        workout: workout,
        originalDate: fromDate,
        currentDate: fromDate,
      ),
    );
  }

  void updateDragTarget(DateTime date) {
    final d = state.dragging;
    if (d == null) return;
    state = state.copyWith(dragging: d.copyWith(currentDate: date));
  }

  void cancelDrag() {
    state = state.copyWith(dragging: null);
  }

  void drop(DateTime targetDate, DateTime today) {
    final session = state.dragging;
    if (session == null) return;

    state = state.copyWith(dragging: null);

    final targetOnly = DateTime(targetDate.year, targetDate.month, targetDate.day);
    final todayOnly = DateTime(today.year, today.month, today.day);
    if (targetOnly.isBefore(todayOnly) || targetOnly == todayOnly) return;

    final targetKey = _keyFor(targetDate);
    final originKey = _keyFor(session.originalDate);

    if (state.schedule.containsKey(targetKey)) return;

    final updated = Map<String, PlanWorkout>.of(state.schedule);
    updated.remove(originKey);
    updated[targetKey] = session.workout;
    state = state.copyWith(schedule: updated);
  }
}
