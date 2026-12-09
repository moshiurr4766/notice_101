import 'dart:async';

import 'package:easy_localization/easy_localization.dart';
import 'package:material_ui/material_ui.dart';

import '../config/app_config.dart';
import '../theme/app_theme.dart';

/// Displays a calm, branded Notice 101 splash screen on cold start and
/// cross-fades smoothly into [child] after [duration].
class SplashGate extends StatefulWidget {
  const SplashGate({
    super.key,
    required this.child,
    this.duration = AppConfig.splashDuration,
  });

  final Widget child;
  final Duration duration;

  @override
  State<SplashGate> createState() => _SplashGateState();
}

class _SplashGateState extends State<SplashGate>
    with SingleTickerProviderStateMixin {
  late bool _showSplash;
  Timer? _timer;
  late final AnimationController _animController;
  late final Animation<double> _fadeAnimation;
  late final Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _showSplash = widget.duration > Duration.zero;
    _animController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 520),
    );
    _fadeAnimation = CurvedAnimation(
      parent: _animController,
      curve: Curves.easeOut,
    );
    _scaleAnimation = Tween<double>(begin: 0.9, end: 1.0).animate(
      CurvedAnimation(parent: _animController, curve: Curves.easeOutCubic),
    );

    if (_showSplash) {
      unawaited(_animController.forward());
      _timer = Timer(widget.duration, () {
        if (!mounted) return;
        setState(() {
          _showSplash = false;
        });
      });
    }
  }

  @override
  void dispose() {
    _timer?.cancel();
    _animController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedSwitcher(
      duration: const Duration(milliseconds: 320),
      switchInCurve: Curves.easeOut,
      switchOutCurve: Curves.easeIn,
      child: _showSplash
          ? _NoticeSplashView(
              key: const ValueKey<String>('notice_splash'),
              fadeAnimation: _fadeAnimation,
              scaleAnimation: _scaleAnimation,
            )
          : KeyedSubtree(
              key: const ValueKey<String>('notice_board'),
              child: widget.child,
            ),
    );
  }
}

class _NoticeSplashView extends StatelessWidget {
  const _NoticeSplashView({
    super.key,
    required this.fadeAnimation,
    required this.scaleAnimation,
  });

  final Animation<double> fadeAnimation;
  final Animation<double> scaleAnimation;

  @override
  Widget build(BuildContext context) {
    final tokens = context.noticeTheme;
    final textTheme = Theme.of(context).textTheme;
    final primary = Theme.of(context).colorScheme.primary;

    return Scaffold(
      backgroundColor: tokens.scaffoldBg,
      body: SafeArea(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(AppSpacing.xl),
            child: FadeTransition(
              opacity: fadeAnimation,
              child: ScaleTransition(
                scale: scaleAnimation,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: <Widget>[
                    Semantics(
                      image: true,
                      label: 'logoSemantic'.tr(),
                      child: Image.asset(
                        AppConfig.logoAssetPath,
                        width: AppSpacing.stateCircleSize + AppSpacing.xl,
                        height: AppSpacing.stateCircleSize + AppSpacing.xl,
                      ),
                    ),
                    const SizedBox(height: AppSpacing.lg),
                    Text(
                      'appTitle'.tr(),
                      textAlign: TextAlign.center,
                      style: textTheme.headlineMedium?.copyWith(
                        color: tokens.unreadTitleColor,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const SizedBox(height: AppSpacing.xs),
                    Text(
                      'splashTagline'.tr(),
                      textAlign: TextAlign.center,
                      style: textTheme.bodyMedium?.copyWith(
                        color: tokens.mutedMetaColor,
                      ),
                    ),
                    const SizedBox(height: AppSpacing.xl),
                    SizedBox(
                      width: AppSpacing.stateCircleSize + AppSpacing.xl,
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(AppRadii.pill),
                        child: LinearProgressIndicator(
                          minHeight: AppSpacing.xs,
                          color: primary,
                          backgroundColor: tokens.unreadCountBg,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
