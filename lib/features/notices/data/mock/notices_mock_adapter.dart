import 'dart:convert';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:flutter/services.dart';

import '../../../../core/config/app_config.dart';
import '../../../../core/debug/debug_flags.dart';

/// Dio [HttpClientAdapter] that simulates a remote Notices REST API locally.
///
/// Endpoints:
/// - `GET /notices` -> `200 { server_time, notices: [...] }`
/// - `GET /notices?filter=unread` -> `200 { server_time, notices: [...] }` (unread only)
/// - `POST /notices/{id}/read` -> `200 { id, is_read: true }`
/// - `POST /notices/{id}/unread` -> `200 { id, is_read: false }`
/// - `POST /notices/read-all` -> `200 { updated: <count> }`
class NoticesMockAdapter implements HttpClientAdapter {
  NoticesMockAdapter({
    required DebugFailureFlags debugFlags,
    Future<String> Function()? loadAssetJson,
    this.loadDelay = AppConfig.loadDelay,
    this.saveDelay = AppConfig.saveDelay,
  }) : _debugFlags = debugFlags,
       _loadAssetJson =
           loadAssetJson ??
           (() => rootBundle.loadString(AppConfig.noticesAssetPath));

  final DebugFailureFlags _debugFlags;
  final Future<String> Function() _loadAssetJson;
  final Duration loadDelay;
  final Duration saveDelay;

  String? _serverTime;
  List<Map<String, dynamic>>? _inMemoryNotices;

  /// Clears cached in-memory notices so the next GET reloads from the JSON seed.
  void resetInMemory() {
    _serverTime = null;
    _inMemoryNotices = null;
  }

  Future<void> _ensureSeeded() async {
    if (_inMemoryNotices != null) return;
    final raw = await _loadAssetJson();
    final decoded = jsonDecode(raw) as Map<String, dynamic>;
    _serverTime = decoded['server_time'] as String;
    final list = decoded['notices'] as List<dynamic>;
    _inMemoryNotices = list
        .map((item) => Map<String, dynamic>.from(item as Map<String, dynamic>))
        .toList();
  }

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    final method = options.method.toUpperCase();
    final path = options.uri.path;

    if (method == 'GET' && path == '/notices') {
      await Future<void>.delayed(loadDelay);
      if (_debugFlags.consumeFailNextLoad()) {
        return _jsonResponse(503, <String, dynamic>{
          'error': 'simulated_load_failure',
        });
      }

      await _ensureSeeded();
      final notices = _debugFlags.returnEmptyList
          ? <Map<String, dynamic>>[]
          : _filteredNotices(options.queryParameters['filter'] as String?);

      return _jsonResponse(200, <String, dynamic>{
        'server_time': _serverTime,
        'notices': notices,
      });
    }

    if (method == 'POST' && path == '/notices/read-all') {
      await Future<void>.delayed(saveDelay);
      if (_debugFlags.consumeFailNextSave()) {
        return _jsonResponse(503, <String, dynamic>{
          'error': 'simulated_save_failure',
        });
      }

      await _ensureSeeded();
      var updated = 0;
      for (final notice in _inMemoryNotices!) {
        if (notice['is_read'] != true) {
          notice['is_read'] = true;
          updated++;
        }
      }
      return _jsonResponse(200, <String, dynamic>{'updated': updated});
    }

    if (method == 'POST' && path.startsWith('/notices/')) {
      final segments = path
          .split('/')
          .where((segment) => segment.isNotEmpty)
          .toList();
      if (segments.length == 3 &&
          segments[0] == 'notices' &&
          (segments[2] == 'read' || segments[2] == 'unread')) {
        await Future<void>.delayed(saveDelay);
        if (_debugFlags.consumeFailNextSave()) {
          return _jsonResponse(503, <String, dynamic>{
            'error': 'simulated_save_failure',
          });
        }

        await _ensureSeeded();
        final targetId = segments[1];
        final markRead = segments[2] == 'read';
        final index = _inMemoryNotices!.indexWhere(
          (notice) => notice['id'] == targetId,
        );
        if (index == -1) {
          return _jsonResponse(404, <String, dynamic>{'error': 'not_found'});
        }
        _inMemoryNotices![index]['is_read'] = markRead;
        return _jsonResponse(200, <String, dynamic>{
          'id': targetId,
          'is_read': markRead,
        });
      }
    }

    return _jsonResponse(404, <String, dynamic>{'error': 'route_not_found'});
  }

  List<Map<String, dynamic>> _filteredNotices(String? filter) {
    final source = _inMemoryNotices ?? const <Map<String, dynamic>>[];
    final iterable = filter == 'unread'
        ? source.where((notice) => notice['is_read'] != true)
        : source;
    return iterable
        .map((notice) => Map<String, dynamic>.from(notice))
        .toList();
  }

  ResponseBody _jsonResponse(int statusCode, Map<String, dynamic> body) {
    return ResponseBody.fromString(
      jsonEncode(body),
      statusCode,
      headers: <String, List<String>>{
        Headers.contentTypeHeader: <String>[Headers.jsonContentType],
      },
    );
  }

  @override
  void close({bool force = false}) {}
}
