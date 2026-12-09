import 'package:shared_preferences/shared_preferences.dart';

import '../../../../core/config/app_config.dart';

/// Local persistence contract for notice read flags.
abstract interface class ReadStateStore {
  Future<Set<String>> getReadIds();
  Future<void> markRead(String id);
  Future<void> markUnread(String id);
  Future<void> markAllRead(Iterable<String> ids);
  Future<void> clear();
}

/// [SharedPreferences]-backed implementation storing read notice IDs.
class SharedPrefsReadStateStore implements ReadStateStore {
  SharedPrefsReadStateStore({
    Future<SharedPreferences> Function()? prefsFactory,
  }) : _prefsFactory = prefsFactory ?? SharedPreferences.getInstance;

  final Future<SharedPreferences> Function() _prefsFactory;

  @override
  Future<Set<String>> getReadIds() async {
    final prefs = await _prefsFactory();
    final stored = prefs.getStringList(AppConfig.readIdsStorageKey);
    return stored == null ? <String>{} : stored.toSet();
  }

  @override
  Future<void> markRead(String id) async {
    final prefs = await _prefsFactory();
    final ids = (prefs.getStringList(AppConfig.readIdsStorageKey) ?? <String>[])
        .toSet()
      ..add(id);
    await prefs.setStringList(AppConfig.readIdsStorageKey, ids.toList());
  }

  @override
  Future<void> markUnread(String id) async {
    final prefs = await _prefsFactory();
    final ids = (prefs.getStringList(AppConfig.readIdsStorageKey) ?? <String>[])
        .toSet()
      ..remove(id);
    await prefs.setStringList(AppConfig.readIdsStorageKey, ids.toList());
  }

  @override
  Future<void> markAllRead(Iterable<String> ids) async {
    final prefs = await _prefsFactory();
    final merged =
        (prefs.getStringList(AppConfig.readIdsStorageKey) ?? <String>[])
            .toSet()
          ..addAll(ids);
    await prefs.setStringList(AppConfig.readIdsStorageKey, merged.toList());
  }

  @override
  Future<void> clear() async {
    final prefs = await _prefsFactory();
    await prefs.remove(AppConfig.readIdsStorageKey);
  }
}
