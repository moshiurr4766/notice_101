import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../../core/debug/debug_flags.dart';
import '../repositories/notices_repository.dart';

part 'notices_repository_provider.g.dart';

/// Provides deterministic debug failure/empty flags across UI and mock API.
@Riverpod(keepAlive: true)
DebugFailureFlags debugFailureFlags(Ref ref) {
  return DebugFailureFlags();
}

/// Domain repository provider, overridden in `main.dart`'s `ProviderScope`
/// with the concrete data implementation.
@Riverpod(keepAlive: true)
NoticesRepository noticesRepository(Ref ref) {
  throw UnimplementedError(
    'noticesRepositoryProvider must be overridden in ProviderScope.',
  );
}
