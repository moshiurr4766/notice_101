import 'package:easy_localization/easy_localization.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/app_theme.dart';

/// Empty state view matching the wireframe ("No notices yet").
class NoticesEmptyView extends StatelessWidget {
  const NoticesEmptyView({
    super.key,
    required this.title,
    required this.subtitle,
    this.icon = Icons.campaign_outlined,
  });

  final String title;
  final String subtitle;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    final tokens = context.noticeTheme;
    final textTheme = Theme.of(context).textTheme;

    return Center(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.xl),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            Container(
              width: AppSpacing.stateCircleSize,
              height: AppSpacing.stateCircleSize,
              decoration: BoxDecoration(
                color: tokens.emptyCircleBg,
                shape: BoxShape.circle,
              ),
              child: Icon(
                icon,
                size: AppSpacing.xxl + AppSpacing.sm,
                color: tokens.unreadIconFg,
              ),
            ),
            const SizedBox(height: AppSpacing.lg),
            Text(
              title,
              textAlign: TextAlign.center,
              style: textTheme.titleLarge?.copyWith(
                color: tokens.unreadTitleColor,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: AppSpacing.sm),
            Text(
              subtitle,
              textAlign: TextAlign.center,
              style: textTheme.bodyMedium?.copyWith(
                color: tokens.mutedMetaColor,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Error state view matching the wireframe ("Couldn't load notices" + Retry).
class NoticesErrorView extends StatelessWidget {
  const NoticesErrorView({super.key, required this.onRetry});

  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    final tokens = context.noticeTheme;
    final textTheme = Theme.of(context).textTheme;
    final errorColor = Theme.of(context).colorScheme.error;

    return Center(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.xl),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            Container(
              width: AppSpacing.stateCircleSize,
              height: AppSpacing.stateCircleSize,
              decoration: BoxDecoration(
                color: tokens.errorCircleBg,
                shape: BoxShape.circle,
              ),
              child: Icon(
                Icons.warning_amber_rounded,
                size: AppSpacing.xxl + AppSpacing.sm,
                color: errorColor,
              ),
            ),
            const SizedBox(height: AppSpacing.lg),
            Text(
              'errorTitle'.tr(),
              textAlign: TextAlign.center,
              style: textTheme.titleLarge?.copyWith(
                color: tokens.unreadTitleColor,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: AppSpacing.sm),
            Text(
              'errorSubtitle'.tr(),
              textAlign: TextAlign.center,
              style: textTheme.bodyMedium?.copyWith(
                color: tokens.mutedMetaColor,
              ),
            ),
            const SizedBox(height: AppSpacing.lg),
            FilledButton(onPressed: onRetry, child: Text('retry'.tr())),
          ],
        ),
      ),
    );
  }
}
