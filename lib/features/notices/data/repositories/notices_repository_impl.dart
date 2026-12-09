import 'package:dio/dio.dart';

import '../../domain/entities/notice.dart';
import '../../domain/repositories/notices_repository.dart';
import '../local/read_state_store.dart';
import '../mock/notices_mock_adapter.dart';
import '../models/notice_dto.dart';

/// Concrete [NoticesRepository] backed by a [Dio] mock API and [ReadStateStore].
class NoticesRepositoryImpl implements NoticesRepository {
  NoticesRepositoryImpl({
    required Dio dio,
    required ReadStateStore readStateStore,
    NoticesMockAdapter? mockAdapter,
  }) : _dio = dio,
       _readStateStore = readStateStore,
       _mockAdapter = mockAdapter;

  final Dio _dio;
  final ReadStateStore _readStateStore;
  final NoticesMockAdapter? _mockAdapter;

  List<String> _knownNoticeIds = const <String>[];

  @override
  Future<NoticesFeed> fetchNotices({bool unreadOnly = false}) async {
    try {
      final response = await _dio.get<Map<String, dynamic>>(
        '/notices',
        queryParameters: unreadOnly
            ? <String, dynamic>{'filter': 'unread'}
            : null,
      );
      final data = response.data;
      if (data == null) {
        throw const NoticeFailure(NoticeFailureReason.loadFailed);
      }

      final dto = NoticesResponseDto.fromJson(data);
      final localReadIds = await _readStateStore.getReadIds();
      _knownNoticeIds = dto.notices.map((item) => item.id).toList();

      final merged = dto.notices
          .map(
            (item) =>
                item.toDomain(isLocallyRead: localReadIds.contains(item.id)),
          )
          .where((notice) => !unreadOnly || !notice.isRead)
          .toList();

      return NoticesFeed(
        serverTime: DateTime.parse(dto.serverTime),
        notices: merged,
      );
    } on NoticeFailure {
      rethrow;
    } on DioException {
      throw const NoticeFailure(NoticeFailureReason.loadFailed);
    } on Object {
      throw const NoticeFailure(NoticeFailureReason.loadFailed);
    }
  }

  @override
  Future<void> markAsRead(String id) async {
    try {
      await _dio.post<Map<String, dynamic>>('/notices/$id/read');
      await _readStateStore.markRead(id);
    } on DioException {
      throw const NoticeFailure(NoticeFailureReason.saveFailed);
    } on Object {
      throw const NoticeFailure(NoticeFailureReason.saveFailed);
    }
  }

  @override
  Future<void> markAsUnread(String id) async {
    try {
      await _dio.post<Map<String, dynamic>>('/notices/$id/unread');
      await _readStateStore.markUnread(id);
    } on DioException {
      throw const NoticeFailure(NoticeFailureReason.saveFailed);
    } on Object {
      throw const NoticeFailure(NoticeFailureReason.saveFailed);
    }
  }

  @override
  Future<int> markAllRead() async {
    try {
      final response = await _dio.post<Map<String, dynamic>>(
        '/notices/read-all',
      );
      final updated = (response.data?['updated'] as num?)?.toInt() ?? 0;
      if (_knownNoticeIds.isNotEmpty) {
        await _readStateStore.markAllRead(_knownNoticeIds);
      }
      return updated;
    } on DioException {
      throw const NoticeFailure(NoticeFailureReason.saveFailed);
    } on Object {
      throw const NoticeFailure(NoticeFailureReason.saveFailed);
    }
  }

  @override
  Future<void> clearLocalReadState() async {
    await _readStateStore.clear();
    _mockAdapter?.resetInMemory();
  }
}
