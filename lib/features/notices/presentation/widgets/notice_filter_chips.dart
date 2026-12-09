import 'package:easy_localization/easy_localization.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/app_theme.dart';
import '../controllers/notices_controller.dart';

/// Filter chip bar (`All`, `Unread`, `Exams`, `Classes`) with accessible sizing.
class NoticeFilterChips extends StatelessWidget {
  const NoticeFilterChips({
    super.key,
    required this.activeFilter,
    required this.onSelected,
  });

  final NoticeFilter activeFilter;
  final ValueChanged<NoticeFilter> onSelected;

  @override
  Widget build(BuildContext context) {
    final tokens = context.noticeTheme;
    final textTheme = Theme.of(context).textTheme;

    return Wrap(
      spacing: AppSpacing.sm,
      runSpacing: AppSpacing.sm,
      children: NoticeFilter.values.map((filter) {
        final isSelected = filter == activeFilter;
        final label = _labelFor(filter);

        return Semantics(
          button: true,
          selected: isSelected,
          label: label,
          child: ConstrainedBox(
            constraints: const BoxConstraints(
              minHeight: AppSpacing.minTapTarget,
              minWidth: AppSpacing.minTapTarget,
            ),
            child: InkWell(
              borderRadius: BorderRadius.circular(AppRadii.pill),
              onTap: () => onSelected(filter),
              child: Center(
                widthFactor: 1,
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 180),
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppSpacing.lg,
                    vertical: AppSpacing.sm,
                  ),
                  decoration: BoxDecoration(
                    color: isSelected
                        ? tokens.chipSelectedBg
                        : tokens.chipUnselectedBg,
                    borderRadius: BorderRadius.circular(AppRadii.pill),
                    border: Border.all(
                      color: isSelected
                          ? tokens.chipSelectedBg
                          : tokens.chipUnselectedBorder,
                    ),
                  ),
                  child: Text(
                    label,
                    style: textTheme.labelLarge?.copyWith(
                      color: isSelected
                          ? tokens.chipSelectedFg
                          : tokens.chipUnselectedFg,
                      fontWeight: isSelected
                          ? FontWeight.w600
                          : FontWeight.w500,
                    ),
                  ),
                ),
              ),
            ),
          ),
        );
      }).toList(),
    );
  }

  String _labelFor(NoticeFilter filter) {
    return switch (filter) {
      NoticeFilter.all => 'filterAll'.tr(),
      NoticeFilter.unread => 'filterUnread'.tr(),
      NoticeFilter.exams => 'filterExams'.tr(),
      NoticeFilter.classes => 'filterClasses'.tr(),
    };
  }
}
