// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'mood_notifier.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(MoodNotifier)
final moodProvider = MoodNotifierProvider._();

final class MoodNotifierProvider
    extends $NotifierProvider<MoodNotifier, MoodState> {
  MoodNotifierProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'moodProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$moodNotifierHash();

  @$internal
  @override
  MoodNotifier create() => MoodNotifier();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(MoodState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<MoodState>(value),
    );
  }
}

String _$moodNotifierHash() => r'd570d39602a9dd362299c33f8ff05f4750cee755';

abstract class _$MoodNotifier extends $Notifier<MoodState> {
  MoodState build();
  @$mustCallSuper
  @override
  void runBuild() {
    final ref = this.ref as $Ref<MoodState, MoodState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<MoodState, MoodState>,
              MoodState,
              Object?,
              Object?
            >;
    element.handleCreate(ref, build);
  }
}
