import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/config/app_config.dart';
import '../../../../core/l10n/relative_time.dart';
import '../../../../core/theme/app_theme.dart';
import '../../domain/providers/notices_repository_provider.dart';
import '../controllers/notices_controller.dart';
import '../widgets/notice_card.dart';
import '../widgets/notice_filter_chips.dart';
import '../widgets/notice_skeleton_list.dart';
import '../widgets/notices_state_views.dart';

/// Single-screen Notice 101 board.
class NoticesScreen extends ConsumerStatefulWidget {
  const NoticesScreen({super.key});

  @override
  ConsumerState<NoticesScreen> createState() => _NoticesScreenState();
}

class _NoticesScreenState extends ConsumerState<NoticesScreen> {
  int? _lastHandledFeedbackSeq;

  @override
  Widget build(BuildContext context) {
    final noticesAsync = ref.watch(noticesControllerProvider);
    final tokens = context.noticeTheme;

    ref.listen<AsyncValue<NoticesViewState>>(noticesControllerProvider, (
      previous,
      next,
    ) {
      final feedback = next.value?.feedback;
      if (feedback == null || feedback.seq == _lastHandledFeedbackSeq) {
        return;
      }
      _lastHandledFeedbackSeq = feedback.seq;
      _handleFeedback(feedback);
    });

    final isLoading = noticesAsync.isLoading;
    final hasError = noticesAsync.hasError;
    final viewState = (isLoading || hasError) ? null : noticesAsync.value;

    return Scaffold(
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            _NoticesHeader(
              unreadCount: viewState?.unreadCount ?? 0,
              showControls: viewState != null,
              isMarkingAll: viewState?.isMarkingAll ?? false,
              onMarkAllRead: () =>
                  ref.read(noticesControllerProvider.notifier).markAllRead(),
              onToggleLanguage: _toggleLanguage,
              onDebugAction: _showDebugStatusSnackBar,
            ),
            if (viewState != null && viewState.notices.isNotEmpty)
              Padding(
                padding: const EdgeInsets.fromLTRB(
                  AppSpacing.lg,
                  AppSpacing.xs,
                  AppSpacing.lg,
                  AppSpacing.md,
                ),
                child: NoticeFilterChips(
                  activeFilter: viewState.activeFilter,
                  onSelected: (filter) => ref
                      .read(noticesControllerProvider.notifier)
                      .setFilter(filter),
                ),
              ),
            Expanded(
              child: Builder(
                builder: (context) {
                  if (isLoading) {
                    return const NoticeSkeletonList();
                  }
                  if (hasError) {
                    return NoticesErrorView(
                      onRetry: () => ref
                          .read(noticesControllerProvider.notifier)
                          .retryLoad(),
                    );
                  }
                  final state = viewState!;
                  final filtered = state.filteredNotices;

                  return RefreshIndicator(
                    color: Theme.of(context).colorScheme.primary,
                    onRefresh: () =>
                        ref.read(noticesControllerProvider.notifier).refresh(),
                    child: filtered.isEmpty
                        ? LayoutBuilder(
                            builder: (context, constraints) {
                              return SingleChildScrollView(
                                physics: const AlwaysScrollableScrollPhysics(),
                                child: ConstrainedBox(
                                  constraints: BoxConstraints(
                                    minHeight: constraints.maxHeight,
                                  ),
                                  child: _buildEmptyForState(state),
                                ),
                              );
                            },
                          )
                        : ListView.separated(
                            physics: const AlwaysScrollableScrollPhysics(),
                            padding: const EdgeInsets.fromLTRB(
                              AppSpacing.lg,
                              AppSpacing.xs,
                              AppSpacing.lg,
                              AppSpacing.xl,
                            ),
                            itemCount: filtered.length,
                            separatorBuilder: (_, _) =>
                                const SizedBox(height: AppSpacing.md),
                            itemBuilder: (context, index) {
                              final notice = filtered[index];
                              return NoticeCard(
                                notice: notice,
                                serverTime: state.serverTime,
                                isExpanded: state.expandedIds.contains(
                                  notice.id,
                                ),
                                isInFlight: state.inFlightIds.contains(
                                  notice.id,
                                ),
                                onTap: () => ref
                                    .read(noticesControllerProvider.notifier)
                                    .onTapNotice(notice.id),
                                onSwipeToggle: () => ref
                                    .read(noticesControllerProvider.notifier)
                                    .toggleReadBySwipe(notice.id),
                                onAttachmentTap: (url) => _showPillSnackBar(
                                  message: 'linkCopied'.tr(
                                    namedArgs: <String, String>{'url': url},
                                  ),
                                ),
                              );
                            },
                          ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
      backgroundColor: tokens.scaffoldBg,
    );
  }

  Widget _buildEmptyForState(NoticesViewState state) {
    if (state.notices.isEmpty) {
      return NoticesEmptyView(
        title: 'emptyTitle'.tr(),
        subtitle: 'emptySubtitle'.tr(),
      );
    }
    if (state.activeFilter == NoticeFilter.unread) {
      return NoticesEmptyView(
        title: 'caughtUpTitle'.tr(),
        subtitle: 'caughtUpSubtitle'.tr(),
        icon: Icons.mark_email_read_outlined,
      );
    }
    return NoticesEmptyView(
      title: 'categoryEmptyTitle'.tr(),
      subtitle: 'categoryEmptySubtitle'.tr(),
    );
  }

  Future<void> _toggleLanguage() async {
    final nextLocale = context.locale.languageCode == 'en'
        ? const Locale('bn')
        : const Locale('en');
    await context.setLocale(nextLocale);
  }

  void _handleFeedback(NoticeFeedback feedback) {
    switch (feedback) {
      case MarkReadFailedFeedback(:final noticeId):
        _showPillSnackBar(
          message: 'markReadFailed'.tr(),
          actionLabel: 'retryUpper'.tr(),
          onAction: () => ref
              .read(noticesControllerProvider.notifier)
              .retryMarkAsRead(noticeId),
        );
      case MarkAllFailedFeedback():
        _showPillSnackBar(
          message: 'markAllReadFailed'.tr(),
          actionLabel: 'retryUpper'.tr(),
          onAction: () =>
              ref.read(noticesControllerProvider.notifier).markAllRead(),
        );
      case RefreshFailedFeedback():
        _showPillSnackBar(
          message: 'refreshFailed'.tr(),
          actionLabel: 'retryUpper'.tr(),
          onAction: () =>
              ref.read(noticesControllerProvider.notifier).refresh(),
        );
      case SwipeToggledFeedback(:final noticeId, :final markedRead):
        _showPillSnackBar(
          message: markedRead
              ? 'markedAsReadUndo'.tr()
              : 'markedAsUnreadUndo'.tr(),
          actionLabel: 'undo'.tr(),
          onAction: () => ref
              .read(noticesControllerProvider.notifier)
              .toggleReadBySwipe(noticeId, emitUndo: false),
        );
    }
  }

  void _showDebugStatusSnackBar(String message) {
    _showPillSnackBar(message: message);
  }

  void _showPillSnackBar({
    required String message,
    String? actionLabel,
    VoidCallback? onAction,
  }) {
    final messenger = ScaffoldMessenger.of(context);
    messenger.hideCurrentSnackBar();
    messenger.showSnackBar(
      SnackBar(
        content: Text(message),
        action: actionLabel != null && onAction != null
            ? SnackBarAction(label: actionLabel, onPressed: onAction)
            : null,
      ),
    );
  }
}

class _NoticesHeader extends ConsumerWidget {
  const _NoticesHeader({
    required this.unreadCount,
    required this.showControls,
    required this.isMarkingAll,
    required this.onMarkAllRead,
    required this.onToggleLanguage,
    required this.onDebugAction,
  });

  final int unreadCount;
  final bool showControls;
  final bool isMarkingAll;
  final VoidCallback onMarkAllRead;
  final VoidCallback onToggleLanguage;
  final ValueChanged<String> onDebugAction;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final tokens = context.noticeTheme;
    final textTheme = Theme.of(context).textTheme;
    final lang = context.locale.languageCode;
    final formattedCount = LocaleTimeFormatter.formatCount(unreadCount, lang);
    final canMarkAll = showControls && unreadCount > 0 && !isMarkingAll;

    return Padding(
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.lg,
        AppSpacing.sm,
        AppSpacing.xs,
        AppSpacing.xs,
      ),
      child: LayoutBuilder(
        builder: (context, constraints) {
          return FittedBox(
            fit: BoxFit.scaleDown,
            alignment: Alignment.centerLeft,
            child: ConstrainedBox(
              constraints: BoxConstraints(minWidth: constraints.maxWidth),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: <Widget>[
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: <Widget>[
                      Semantics(
                        image: true,
                        label: 'logoSemantic'.tr(),
                        child: Image.asset(
                          AppConfig.logoAssetPath,
                          width: AppSpacing.xl + AppSpacing.xxs,
                          height: AppSpacing.xl + AppSpacing.xxs,
                        ),
                      ),
                      const SizedBox(width: AppSpacing.sm),
                      Text(
                        'noticesTitle'.tr(),
                        maxLines: 1,
                        style: textTheme.headlineSmall?.copyWith(
                          color: tokens.unreadTitleColor,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      if (showControls && unreadCount > 0) ...<Widget>[
                        const SizedBox(width: AppSpacing.sm),
                        Semantics(
                          label: 'unreadCountSemantic'.tr(
                            namedArgs: <String, String>{
                              'count': formattedCount,
                            },
                          ),
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: AppSpacing.sm,
                              vertical: AppSpacing.xxs,
                            ),
                            decoration: BoxDecoration(
                              color: tokens.unreadCountBg,
                              borderRadius: BorderRadius.circular(
                                AppRadii.pill,
                              ),
                            ),
                            child: Text(
                              formattedCount,
                              style: textTheme.labelMedium?.copyWith(
                                color: tokens.unreadCountFg,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ],
                  ),
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: <Widget>[
                      const SizedBox(width: AppSpacing.sm),
                      if (showControls)
                        TextButton(
                          onPressed: canMarkAll ? onMarkAllRead : null,
                          style: TextButton.styleFrom(
                            minimumSize: const Size(
                              AppSpacing.minTapTarget,
                              AppSpacing.minTapTarget,
                            ),
                            padding: const EdgeInsets.symmetric(
                              horizontal: AppSpacing.sm,
                            ),
                            foregroundColor: Theme.of(context)
                                .colorScheme
                                .primary,
                            disabledForegroundColor: tokens.mutedMetaColor,
                          ),
                          child: Text(
                            'markAllRead'.tr(),
                            maxLines: 1,
                            style: textTheme.labelLarge?.copyWith(
                              fontWeight: FontWeight.w600,
                              color: canMarkAll
                                  ? Theme.of(context).colorScheme.primary
                                  : tokens.mutedMetaColor,
                            ),
                          ),
                        ),
                      _LanguageToggleButton(onTap: onToggleLanguage),
                      if (kDebugMode)
                        _DebugMenuButton(onDebugAction: onDebugAction),
                    ],
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

class _LanguageToggleButton extends StatelessWidget {
  const _LanguageToggleButton({required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final tokens = context.noticeTheme;
    final lang = context.locale.languageCode;
    final label = lang == 'en' ? 'switchToBangla'.tr() : 'switchToEnglish'.tr();

    return Tooltip(
      message: 'languageToggleTooltip'.tr(),
      child: ConstrainedBox(
        constraints: const BoxConstraints(
          minWidth: AppSpacing.minTapTarget,
          minHeight: AppSpacing.minTapTarget,
        ),
        child: InkWell(
          borderRadius: BorderRadius.circular(AppRadii.pill),
          onTap: onTap,
          child: Center(
            widthFactor: 1,
            child: Container(
              padding: const EdgeInsets.symmetric(
                horizontal: AppSpacing.sm + AppSpacing.xxs,
                vertical: AppSpacing.xs + AppSpacing.xxs,
              ),
              decoration: BoxDecoration(
                color: tokens.chipUnselectedBg,
                borderRadius: BorderRadius.circular(AppRadii.pill),
                border: Border.all(color: tokens.chipUnselectedBorder),
              ),
              child: Text(
                label,
                style: Theme.of(context).textTheme.labelMedium?.copyWith(
                  color: tokens.unreadTitleColor,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

enum _DebugAction {
  failNextLoad,
  simulateLoadError,
  failNextSave,
  toggleEmpty,
  resetLocal,
}

class _DebugMenuButton extends ConsumerWidget {
  const _DebugMenuButton({required this.onDebugAction});

  final ValueChanged<String> onDebugAction;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final flags = ref.watch(debugFailureFlagsProvider);
    final tokens = context.noticeTheme;

    return PopupMenuButton<_DebugAction>(
      tooltip: 'debugMenuTooltip'.tr(),
      icon: Icon(Icons.bug_report_outlined, color: tokens.mutedMetaColor),
      constraints: const BoxConstraints(
        minWidth: AppSpacing.minTapTarget,
        minHeight: AppSpacing.minTapTarget,
      ),
      onSelected: (action) async {
        switch (action) {
          case _DebugAction.failNextLoad:
            flags.failNextLoadOnce = true;
            onDebugAction('debugArmedLoad'.tr());
          case _DebugAction.simulateLoadError:
            flags.failNextLoadOnce = true;
            await ref.read(noticesControllerProvider.notifier).retryLoad();
          case _DebugAction.failNextSave:
            flags.failNextSaveOnce = true;
            onDebugAction('debugArmedSave'.tr());
          case _DebugAction.toggleEmpty:
            flags.returnEmptyList = !flags.returnEmptyList;
            onDebugAction(
              flags.returnEmptyList
                  ? 'debugEmptyOn'.tr()
                  : 'debugEmptyOff'.tr(),
            );
            await ref.read(noticesControllerProvider.notifier).retryLoad();
          case _DebugAction.resetLocal:
            await ref
                .read(noticesControllerProvider.notifier)
                .resetLocalReadState();
        }
      },
      itemBuilder: (context) => <PopupMenuEntry<_DebugAction>>[
        PopupMenuItem<_DebugAction>(
          value: _DebugAction.failNextLoad,
          child: Text('debugFailNextLoad'.tr()),
        ),
        PopupMenuItem<_DebugAction>(
          value: _DebugAction.simulateLoadError,
          child: Text('debugSimulateLoadError'.tr()),
        ),
        PopupMenuItem<_DebugAction>(
          value: _DebugAction.failNextSave,
          child: Text('debugFailNextSave'.tr()),
        ),
        PopupMenuItem<_DebugAction>(
          value: _DebugAction.toggleEmpty,
          child: Text('debugToggleEmpty'.tr()),
        ),
        PopupMenuItem<_DebugAction>(
          value: _DebugAction.resetLocal,
          child: Text('debugResetLocal'.tr()),
        ),
      ],
    );
  }
}
