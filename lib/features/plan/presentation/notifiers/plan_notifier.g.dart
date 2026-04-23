// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'plan_notifier.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(PlanNotifier)
final planProvider = PlanNotifierProvider._();

final class PlanNotifierProvider
    extends $NotifierProvider<PlanNotifier, PlanState> {
  PlanNotifierProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'planProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$planNotifierHash();

  @$internal
  @override
  PlanNotifier create() => PlanNotifier();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(PlanState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<PlanState>(value),
    );
  }
}

String _$planNotifierHash() => r'1902549a50ec69c5c7a9e45f0ebe6d09c83c4680';

abstract class _$PlanNotifier extends $Notifier<PlanState> {
  PlanState build();
  @$mustCallSuper
  @override
  void runBuild() {
    final ref = this.ref as $Ref<PlanState, PlanState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<PlanState, PlanState>,
              PlanState,
              Object?,
              Object?
            >;
    element.handleCreate(ref, build);
  }
}
