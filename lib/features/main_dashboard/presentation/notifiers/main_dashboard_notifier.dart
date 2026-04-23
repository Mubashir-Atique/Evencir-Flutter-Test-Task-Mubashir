import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'main_dashboard_notifier.g.dart';

@riverpod
class MainDashboardNotifier extends _$MainDashboardNotifier {
  @override
  int build() => 0;

  void setTab(int index) => state = index;
}
