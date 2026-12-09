// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'notices_repository_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Provides deterministic debug failure/empty flags across UI and mock API.

@ProviderFor(debugFailureFlags)
final debugFailureFlagsProvider = DebugFailureFlagsProvider._();

/// Provides deterministic debug failure/empty flags across UI and mock API.

final class DebugFailureFlagsProvider
    extends
        $FunctionalProvider<
          DebugFailureFlags,
          DebugFailureFlags,
          DebugFailureFlags
        >
    with $Provider<DebugFailureFlags> {
  /// Provides deterministic debug failure/empty flags across UI and mock API.
  DebugFailureFlagsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'debugFailureFlagsProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$debugFailureFlagsHash();

  @$internal
  @override
  $ProviderElement<DebugFailureFlags> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  DebugFailureFlags create(Ref ref) {
    return debugFailureFlags(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(DebugFailureFlags value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<DebugFailureFlags>(value),
    );
  }
}

String _$debugFailureFlagsHash() => r'c50bbceaf3647bdb1f6937976265b298acc8700b';

/// Domain repository provider, overridden in `main.dart`'s `ProviderScope`
/// with the concrete data implementation.

@ProviderFor(noticesRepository)
final noticesRepositoryProvider = NoticesRepositoryProvider._();

/// Domain repository provider, overridden in `main.dart`'s `ProviderScope`
/// with the concrete data implementation.

final class NoticesRepositoryProvider
    extends
        $FunctionalProvider<
          NoticesRepository,
          NoticesRepository,
          NoticesRepository
        >
    with $Provider<NoticesRepository> {
  /// Domain repository provider, overridden in `main.dart`'s `ProviderScope`
  /// with the concrete data implementation.
  NoticesRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'noticesRepositoryProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$noticesRepositoryHash();

  @$internal
  @override
  $ProviderElement<NoticesRepository> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  NoticesRepository create(Ref ref) {
    return noticesRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(NoticesRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<NoticesRepository>(value),
    );
  }
}

String _$noticesRepositoryHash() => r'acbe7dfa3009873976ef58cc0e4c724fae5777ba';
