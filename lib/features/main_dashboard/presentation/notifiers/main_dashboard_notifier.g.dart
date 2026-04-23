// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'main_dashboard_notifier.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(MainDashboardNotifier)
final mainDashboardProvider = MainDashboardNotifierProvider._();

final class MainDashboardNotifierProvider
    extends $NotifierProvider<MainDashboardNotifier, int> {
  MainDashboardNotifierProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'mainDashboardProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$mainDashboardNotifierHash();

  @$internal
  @override
  MainDashboardNotifier create() => MainDashboardNotifier();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(int value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<int>(value),
    );
  }
}

String _$mainDashboardNotifierHash() =>
    r'fcae040b5ec435d7d0833ee0820b792974bddf5d';

abstract class _$MainDashboardNotifier extends $Notifier<int> {
  int build();
  @$mustCallSuper
  @override
  void runBuild() {
    final ref = this.ref as $Ref<int, int>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<int, int>,
              int,
              Object?,
              Object?
            >;
    element.handleCreate(ref, build);
  }
}
