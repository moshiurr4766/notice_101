import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/l10n/relative_time.dart';
import '../../../../core/theme/app_theme.dart';
import '../../domain/entities/notice.dart';

/// Calm, scannable notice card that expands in place on tap and supports
/// swipe-to-toggle read state.
class NoticeCard extends StatelessWidget {
  const NoticeCard({
    super.key,
    required this.notice,
    required this.serverTime,
    required this.isExpanded,
    required this.isInFlight,
    required this.onTap,
    required this.onSwipeToggle,
    required this.onAttachmentTap,
  });

  final Notice notice;
  final DateTime serverTime;
  final bool isExpanded;
  final bool isInFlight;
  final VoidCallback onTap;
  final VoidCallback onSwipeToggle;
  final ValueChanged<String> onAttachmentTap;

  @override
  Widget build(BuildContext context) {
    final tokens = context.noticeTheme;
    final textTheme = Theme.of(context).textTheme;
    final lang = context.locale.languageCode;

    final title = notice.localizedTitle(lang);
    final body = notice.localizedBody(lang);
    final relativeTime = LocaleTimeFormatter.formatRelative(
      publishedAt: notice.publishedAt,
      referenceTime: serverTime,
      languageCode: lang,
    );
    final categoryLabel = _categoryLabel(notice.category);
    final metaLine = '$relativeTime · $categoryLabel';
    final isUnread = !notice.isRead;

    final semanticState = isUnread
        ? 'semanticUnread'.tr()
        : 'semanticRead'.tr();
    final semanticAction = isExpanded
        ? 'semanticTapToCollapse'.tr()
        : 'semanticTapToExpand'.tr();

    return Dismissible(
      key: ValueKey<String>('dismiss_${notice.id}'),
      direction: isInFlight
          ? DismissDirection.none
          : DismissDirection.horizontal,
      confirmDismiss: (_) async {
        onSwipeToggle();
        return false;
      },
      background: _SwipeActionBackground(
        alignment: Alignment.centerLeft,
        color: isUnread ? tokens.swipeReadBg : tokens.swipeUnreadBg,
        icon: isUnread
            ? Icons.mark_email_read_outlined
            : Icons.mark_email_unread_outlined,
        label: isUnread
            ? 'semanticSwipeMarkRead'.tr()
            : 'semanticSwipeMarkUnread'.tr(),
      ),
      secondaryBackground: _SwipeActionBackground(
        alignment: Alignment.centerRight,
        color: isUnread ? tokens.swipeReadBg : tokens.swipeUnreadBg,
        icon: isUnread
            ? Icons.mark_email_read_outlined
            : Icons.mark_email_unread_outlined,
        label: isUnread
            ? 'semanticSwipeMarkRead'.tr()
            : 'semanticSwipeMarkUnread'.tr(),
      ),
      child: Semantics(
        button: true,
        label: '$semanticState, $title, $metaLine. $semanticAction',
        child: AnimatedOpacity(
          duration: const Duration(milliseconds: 220),
          opacity: isUnread ? 1.0 : 0.72,
          child: Material(
            color: isUnread ? tokens.unreadCardBg : tokens.readCardBg,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(AppRadii.md),
              side: BorderSide(
                color: isUnread
                    ? tokens.unreadCardBorder
                    : tokens.readCardBorder,
              ),
            ),
            child: InkWell(
              borderRadius: BorderRadius.circular(AppRadii.md),
              onTap: isInFlight ? null : onTap,
              child: ConstrainedBox(
                constraints: const BoxConstraints(
                  minHeight: AppSpacing.minTapTarget,
                ),
                child: Padding(
                  padding: const EdgeInsets.all(AppSpacing.lg),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: <Widget>[
                          _CategoryIconBox(
                            category: notice.category,
                            isUnread: isUnread,
                          ),
                          const SizedBox(width: AppSpacing.md),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: <Widget>[
                                Row(
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: <Widget>[
                                    if (isUnread) ...<Widget>[
                                      Container(
                                        width: AppSpacing.unreadDotSize,
                                        height: AppSpacing.unreadDotSize,
                                        decoration: BoxDecoration(
                                          color: tokens.newBadgeColor,
                                          shape: BoxShape.circle,
                                        ),
                                      ),
                                      const SizedBox(width: AppSpacing.sm),
                                    ],
                                    Expanded(
                                      child: Text(
                                        title,
                                        style: textTheme.titleMedium?.copyWith(
                                          color: isUnread
                                              ? tokens.unreadTitleColor
                                              : tokens.readTitleColor,
                                          fontWeight: isUnread
                                              ? FontWeight.w700
                                              : FontWeight.w500,
                                          height: 1.25,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: AppSpacing.xs),
                                Text(
                                  metaLine,
                                  style: textTheme.bodySmall?.copyWith(
                                    color: tokens.mutedMetaColor,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          if (isUnread) ...<Widget>[
                            const SizedBox(width: AppSpacing.sm),
                            Padding(
                              padding: const EdgeInsets.only(
                                top: AppSpacing.xxs,
                              ),
                              child: Text(
                                'badgeNew'.tr(),
                                style: textTheme.labelMedium?.copyWith(
                                  color: tokens.newBadgeColor,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ),
                          ],
                        ],
                      ),
                      AnimatedSize(
                        duration: const Duration(milliseconds: 220),
                        curve: Curves.easeOutCubic,
                        alignment: Alignment.topCenter,
                        child: isExpanded
                            ? Padding(
                                padding: const EdgeInsets.only(
                                  left: AppSpacing.iconBoxSize + AppSpacing.md,
                                  top: AppSpacing.md,
                                ),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: <Widget>[
                                    Text(
                                      body,
                                      style: textTheme.bodyMedium?.copyWith(
                                        color: tokens.bodyTextColor,
                                        height: 1.45,
                                      ),
                                    ),
                                    if (notice.link != null) ...<Widget>[
                                      const SizedBox(height: AppSpacing.md),
                                      _AttachmentChip(
                                        url: notice.link!,
                                        onTap: () {
                                          Clipboard.setData(
                                            ClipboardData(text: notice.link!),
                                          );
                                          onAttachmentTap(notice.link!);
                                        },
                                      ),
                                    ],
                                  ],
                                ),
                              )
                            : const SizedBox.shrink(),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  String _categoryLabel(NoticeCategory category) {
    return switch (category) {
      NoticeCategory.exams => 'categoryExams'.tr(),
      NoticeCategory.classes => 'categoryClasses'.tr(),
      NoticeCategory.general => 'categoryGeneral'.tr(),
    };
  }
}

class _CategoryIconBox extends StatelessWidget {
  const _CategoryIconBox({required this.category, required this.isUnread});

  final NoticeCategory category;
  final bool isUnread;

  @override
  Widget build(BuildContext context) {
    final tokens = context.noticeTheme;
    return Container(
      width: AppSpacing.iconBoxSize,
      height: AppSpacing.iconBoxSize,
      decoration: BoxDecoration(
        color: isUnread ? tokens.unreadIconBg : tokens.readIconBg,
        borderRadius: BorderRadius.circular(AppRadii.md),
      ),
      child: Icon(
        _iconFor(category),
        color: isUnread ? tokens.unreadIconFg : tokens.readIconFg,
        size: AppSpacing.xl,
      ),
    );
  }

  IconData _iconFor(NoticeCategory category) {
    return switch (category) {
      NoticeCategory.exams => Icons.assignment_outlined,
      NoticeCategory.classes => Icons.ondemand_video_outlined,
      NoticeCategory.general => Icons.campaign_outlined,
    };
  }
}

class _AttachmentChip extends StatelessWidget {
  const _AttachmentChip({required this.url, required this.onTap});

  final String url;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final tokens = context.noticeTheme;
    final textTheme = Theme.of(context).textTheme;
    final uri = Uri.tryParse(url);
    final lastSegment = uri?.pathSegments
        .where((segment) => segment.isNotEmpty)
        .lastOrNull;
    final label = (lastSegment != null && lastSegment.isNotEmpty)
        ? lastSegment
        : 'attachmentLabel'.tr();

    return Semantics(
      button: true,
      label: '${'attachmentLabel'.tr()}: $label',
      child: ConstrainedBox(
        constraints: const BoxConstraints(minHeight: AppSpacing.minTapTarget),
        child: InkWell(
          borderRadius: BorderRadius.circular(AppRadii.pill),
          onTap: onTap,
          child: Center(
            widthFactor: 1,
            child: Container(
              padding: const EdgeInsets.symmetric(
                horizontal: AppSpacing.md,
                vertical: AppSpacing.sm,
              ),
              decoration: BoxDecoration(
                color: tokens.attachmentBg,
                borderRadius: BorderRadius.circular(AppRadii.pill),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: <Widget>[
                  Icon(
                    Icons.link_rounded,
                    size: AppSpacing.lg,
                    color: tokens.attachmentFg,
                  ),
                  const SizedBox(width: AppSpacing.xs),
                  Flexible(
                    child: Text(
                      label,
                      overflow: TextOverflow.ellipsis,
                      style: textTheme.labelMedium?.copyWith(
                        color: tokens.attachmentFg,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _SwipeActionBackground extends StatelessWidget {
  const _SwipeActionBackground({
    required this.alignment,
    required this.color,
    required this.icon,
    required this.label,
  });

  final Alignment alignment;
  final Color color;
  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    final onActionColor = Theme.of(context).colorScheme.onPrimary;
    return Container(
      alignment: alignment,
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.xl),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(AppRadii.md),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          Icon(icon, color: onActionColor),
          const SizedBox(width: AppSpacing.sm),
          Text(
            label,
            style: Theme.of(context).textTheme.labelLarge
                ?.copyWith(color: onActionColor, fontWeight: FontWeight.w600),
          ),
        ],
      ),
    );
  }
}
