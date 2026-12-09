import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/app_theme.dart';
import '../../../../core/widgets/pulse_box.dart';

/// 5-row skeleton placeholder list matching the Loading wireframe.
class NoticeSkeletonList extends StatelessWidget {
  const NoticeSkeletonList({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      physics: const NeverScrollableScrollPhysics(),
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.lg,
        AppSpacing.sm,
        AppSpacing.lg,
        AppSpacing.xl,
      ),
      itemCount: 5,
      separatorBuilder: (_, _) => const SizedBox(height: AppSpacing.md),
      itemBuilder: (context, index) {
        return const _SkeletonRow();
      },
    );
  }
}

class _SkeletonRow extends StatelessWidget {
  const _SkeletonRow();

  @override
  Widget build(BuildContext context) {
    return const Padding(
      padding: EdgeInsets.symmetric(vertical: AppSpacing.xs),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: <Widget>[
          PulseBox(
            width: AppSpacing.iconBoxSize,
            height: AppSpacing.iconBoxSize,
            borderRadius: AppRadii.md,
          ),
          SizedBox(width: AppSpacing.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                PulseBox(
                  width: double.infinity,
                  height: 14,
                  borderRadius: AppRadii.sm,
                ),
                SizedBox(height: AppSpacing.sm),
                FractionallySizedBox(
                  widthFactor: 0.72,
                  child: PulseBox(
                    width: double.infinity,
                    height: 12,
                    borderRadius: AppRadii.sm,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
