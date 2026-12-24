import 'package:material_ui/material_ui.dart';

import '../l10n/generated/app_localizations.dart';
import '../widgets/json_editor_logo.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({
    super.key,
    required this.onFinished,
    this.isReady = true,
  });

  final VoidCallback onFinished;
  final bool isReady;

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with TickerProviderStateMixin {
  static const _fontFallback = <String>[
    'SF Pro Text',
    'SF Pro Display',
    '.SF UI Text',
    '.SF UI Display',
  ];

  static const _background = Color(0xFF000000);
  static const _surface = Color(0xFF101014);
  static const _primaryText = Color(0xFFFFFFFF);
  static const _secondaryText = Color(0xFFA1A1AA);
  static const _accentBlue = Color(0xFF3987FF);
  static const _border = Color(0xFF25252B);

  static const double _logoSize = 84;

  late final AnimationController _controller;
  late final AnimationController _exitController;

  // Phase 1: Logo entrance
  late final Animation<double> _logoFade;
  late final Animation<double> _logoScale;

  // Phase 2: Typography entrance (staggered)
  late final Animation<double> _titleFade;
  late final Animation<Offset> _titleSlide;
  late final Animation<double> _subtitleFade;
  late final Animation<Offset> _subtitleSlide;

  // Phase 3: Logo horizontal light sweep / shimmer
  late final Animation<double> _shimmerProgress;

  // Phase 4: Minimal bottom progress line
  late final Animation<double> _progress;
  late final Animation<double> _indicatorFade;

  // Phase 5: Smooth fade-out transition
  late final Animation<double> _exitOpacity;

  bool _minDurationCompleted = false;
  bool _finishing = false;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 4500),
    );

    _exitController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 400),
    );

    // Phase 1: Logo entrance
    _logoFade = CurvedAnimation(
      parent: _controller,
      curve: const Interval(0.0, 0.30, curve: Curves.easeOutCubic),
    );

    _logoScale = Tween<double>(begin: 0.86, end: 1.0).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.0, 0.36, curve: Curves.easeOutCubic),
      ),
    );

    // Phase 2: Staggered typography entrance
    final titleCurve = CurvedAnimation(
      parent: _controller,
      curve: const Interval(0.18, 0.48, curve: Curves.easeOutCubic),
    );
    _titleFade = titleCurve;
    _titleSlide = Tween<Offset>(
      begin: const Offset(0, 0.25),
      end: Offset.zero,
    ).animate(titleCurve);

    final subtitleCurve = CurvedAnimation(
      parent: _controller,
      curve: const Interval(0.28, 0.58, curve: Curves.easeOutCubic),
    );
    _subtitleFade = subtitleCurve;
    _subtitleSlide = Tween<Offset>(
      begin: const Offset(0, 0.25),
      end: Offset.zero,
    ).animate(subtitleCurve);

    // Phase 3: Subtle logo shimmer sweep
    _shimmerProgress = CurvedAnimation(
      parent: _controller,
      curve: const Interval(0.44, 0.78, curve: Curves.easeInOutCubic),
    );

    // Phase 4: Thin progress indicator
    _indicatorFade = CurvedAnimation(
      parent: _controller,
      curve: const Interval(0.08, 0.28, curve: Curves.easeOutCubic),
    );
    _progress = CurvedAnimation(
      parent: _controller,
      curve: const Interval(0.08, 0.96, curve: Curves.easeInOutCubic),
    );

    // Phase 5: Smooth fade-out
    _exitOpacity = Tween<double>(begin: 1.0, end: 0.0).animate(
      CurvedAnimation(
        parent: _exitController,
        curve: Curves.easeOutCubic,
      ),
    );

    _controller.addStatusListener((status) {
      if (status == AnimationStatus.completed && mounted) {
        _minDurationCompleted = true;
        _tryFinish();
      }
    });

    _exitController.addStatusListener((status) {
      if (status == AnimationStatus.completed && mounted) {
        widget.onFinished();
      }
    });

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        _controller.forward();
      }
    });
  }

  @override
  void didUpdateWidget(covariant SplashScreen oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.isReady && !oldWidget.isReady) {
      _tryFinish();
    }
  }

  void _tryFinish() {
    if (!_minDurationCompleted || !widget.isReady || _finishing || !mounted) {
      return;
    }
    _finishing = true;
    _exitController.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    _exitController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final logoRadius = BorderRadius.circular(_logoSize * 0.27);

    return Scaffold(
      backgroundColor: _background,
      body: FadeTransition(
        opacity: _exitOpacity,
        child: Stack(
          children: [
            Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // Phase 1 & Phase 3: Logo entrance + understated radial glow + shimmer
                  FadeTransition(
                    opacity: _logoFade,
                    child: ScaleTransition(
                      scale: _logoScale,
                      child: SizedBox(
                        width: 180,
                        height: 180,
                        child: Stack(
                          alignment: Alignment.center,
                          children: [
                            DecoratedBox(
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                gradient: RadialGradient(
                                  colors: [
                                    _accentBlue.withValues(alpha: 0.14),
                                    _accentBlue.withValues(alpha: 0.04),
                                    _background.withValues(alpha: 0.0),
                                  ],
                                  stops: const [0.0, 0.45, 1.0],
                                ),
                              ),
                              child: const SizedBox.expand(),
                            ),
                            SizedBox(
                              width: _logoSize,
                              height: _logoSize,
                              child: ClipRRect(
                                borderRadius: logoRadius,
                                child: Stack(
                                  fit: StackFit.expand,
                                  children: [
                                    const JsonEditorLogo(size: _logoSize),
                                    IgnorePointer(
                                      child: AnimatedBuilder(
                                        animation: _shimmerProgress,
                                        builder: (context, _) {
                                          final t = _shimmerProgress.value;
                                          if (t <= 0.0 || t >= 1.0) {
                                            return const SizedBox.shrink();
                                          }
                                          final dx = -1.6 + (3.2 * t);
                                          return FractionalTranslation(
                                            translation: Offset(dx, 0),
                                            child: DecoratedBox(
                                              decoration: BoxDecoration(
                                                gradient: LinearGradient(
                                                  begin: Alignment.topLeft,
                                                  end: Alignment.bottomRight,
                                                  colors: [
                                                    _accentBlue.withValues(
                                                      alpha: 0.0,
                                                    ),
                                                    _accentBlue.withValues(
                                                      alpha: 0.22,
                                                    ),
                                                    Colors.white.withValues(
                                                      alpha: 0.18,
                                                    ),
                                                    _accentBlue.withValues(
                                                      alpha: 0.0,
                                                    ),
                                                  ],
                                                  stops: const [
                                                    0.15,
                                                    0.45,
                                                    0.55,
                                                    0.85,
                                                  ],
                                                ),
                                              ),
                                            ),
                                          );
                                        },
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  // Phase 2: Staggered typography entrance
                  SlideTransition(
                    position: _titleSlide,
                    child: FadeTransition(
                      opacity: _titleFade,
                      child: Text(
                        AppLocalizations.of(context).appTitle,
                        style: const TextStyle(
                          fontSize: 28,
                          fontWeight: FontWeight.w700,
                          letterSpacing: -0.6,
                          color: _primaryText,
                          fontFamilyFallback: _fontFallback,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 8),
                  SlideTransition(
                    position: _subtitleSlide,
                    child: FadeTransition(
                      opacity: _subtitleFade,
                      child: Text(
                        AppLocalizations.of(context).splashSubtitle,
                        style: const TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w400,
                          letterSpacing: 0.1,
                          color: _secondaryText,
                          fontFamilyFallback: _fontFallback,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            // Phase 4: Minimal bottom loading indicator
            SafeArea(
              child: Align(
                alignment: Alignment.bottomCenter,
                child: Padding(
                  padding: const EdgeInsets.only(bottom: 40),
                  child: FadeTransition(
                    opacity: _indicatorFade,
                    child: Container(
                      width: 120,
                      height: 2.5,
                      decoration: BoxDecoration(
                        color: _surface,
                        borderRadius: BorderRadius.circular(1.25),
                        border: Border.all(
                          color: _border,
                          width: 0.5,
                        ),
                      ),
                      clipBehavior: Clip.antiAlias,
                      alignment: Alignment.centerLeft,
                      child: AnimatedBuilder(
                        animation: _progress,
                        builder: (context, child) {
                          return FractionallySizedBox(
                            widthFactor: _progress.value,
                            heightFactor: 1.0,
                            child: child,
                          );
                        },
                        child: const ColoredBox(color: _accentBlue),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
