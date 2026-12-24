import 'package:material_ui/material_ui.dart';
import '../l10n/generated/app_localizations.dart';
import '../theme/app_theme.dart';

class _OnboardingPalette {
  final Color background;
  final Color surface;
  final Color surfaceSecondary;
  final Color subtleBorder;
  final Color border;
  final Color accent;
  final Color textPrimary;
  final Color textSecondary;
  final Color inactiveDot;
  final Color success;
  final Color pillBg;
  final Color syntaxKey;
  final Color syntaxString;
  final Color syntaxNumber;
  final Color syntaxBool;
  final Color syntaxPunctuation;

  const _OnboardingPalette({
    required this.background,
    required this.surface,
    required this.surfaceSecondary,
    required this.subtleBorder,
    required this.border,
    required this.accent,
    required this.textPrimary,
    required this.textSecondary,
    required this.inactiveDot,
    required this.success,
    required this.pillBg,
    required this.syntaxKey,
    required this.syntaxString,
    required this.syntaxNumber,
    required this.syntaxBool,
    required this.syntaxPunctuation,
  });

  static const _OnboardingPalette dark = _OnboardingPalette(
    background: Color(0xFF000000),
    surface: Color(0xFF1C1C1E),
    surfaceSecondary: Color(0xFF252529),
    subtleBorder: Color(0x14FFFFFF),
    border: Color(0xFF2C2C2E),
    accent: Color(0xFF0A84FF),
    textPrimary: Color(0xFFFFFFFF),
    textSecondary: Color(0xFFA1A1AA),
    inactiveDot: Color(0xFF3A3A3C),
    success: Color(0xFF30D158),
    pillBg: Color(0xD9000000),
    syntaxKey: Color(0xFF64D2FF),
    syntaxString: Color(0xFF30D158),
    syntaxNumber: Color(0xFFFFD60A),
    syntaxBool: Color(0xFFBF5AF2),
    syntaxPunctuation: Color(0xFF8E8E93),
  );

  static const _OnboardingPalette light = _OnboardingPalette(
    background: Color(0xFFF2F2F7),
    surface: Color(0xFFFFFFFF),
    surfaceSecondary: Color(0xFFF2F2F7),
    subtleBorder: Color(0xFFE5E5EA),
    border: Color(0xFFE5E5EA),
    accent: Color(0xFF007AFF),
    textPrimary: Color(0xFF1C1C1E),
    textSecondary: Color(0xFF6E6E73),
    inactiveDot: Color(0xFFD1D1D6),
    success: Color(0xFF248A3D),
    pillBg: Color(0xF2FFFFFF),
    syntaxKey: Color(0xFF0055B3),
    syntaxString: Color(0xFF1C7C54),
    syntaxNumber: Color(0xFFB25000),
    syntaxBool: Color(0xFF7B2CBF),
    syntaxPunctuation: Color(0xFF6E6E73),
  );

  static _OnboardingPalette of(BuildContext context) {
    final bool isDark = Theme.of(context).brightness == Brightness.dark;
    return isDark ? dark : light;
  }
}

const List<String> _kFontFallback = [
  'SF Pro Text',
  'SF Pro Display',
  '.SF UI Text',
  '.SF UI Display',
];

class _OnboardingPageData {
  final String title;
  final String description;

  const _OnboardingPageData({
    required this.title,
    required this.description,
  });
}

const List<_OnboardingPageData> _kPages = [
  _OnboardingPageData(
    title: 'JSON Editing, Simplified.',
    description:
        'A clean and powerful workspace to create, edit, and manage your JSON files.',
  ),
  _OnboardingPageData(
    title: 'Everything You Need to Edit.',
    description:
        'Format, validate, beautify, and minify JSON with powerful built-in tools.',
  ),
  _OnboardingPageData(
    title: 'Your Files, Your Workspace.',
    description:
        'Import, organize, save, and access your JSON files whenever you need them.',
  ),
  _OnboardingPageData(
    title: 'Start Building Something Great.',
    description:
        'Everything you need for a smoother JSON editing experience, right at your fingertips.',
  ),
];

class OnboardingScreen extends StatefulWidget {
  final VoidCallback onComplete;

  const OnboardingScreen({
    super.key,
    required this.onComplete,
  });

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen>
    with TickerProviderStateMixin {
  late final PageController _pageController;
  late final AnimationController _entranceController;
  late final AnimationController _transformController;
  late final Animation<double> _fadeAnimation;
  late final Animation<Offset> _slideAnimation;

  int _currentPage = 0;

  bool get _isFirstPage => _currentPage == 0;
  bool get _isLastPage => _currentPage == _kPages.length - 1;

  @override
  void initState() {
    super.initState();
    _pageController = PageController();

    _entranceController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 520),
    );
    _fadeAnimation = CurvedAnimation(
      parent: _entranceController,
      curve: Curves.easeOutCubic,
    );
    _slideAnimation = Tween<Offset>(
      begin: const Offset(0, 0.04),
      end: Offset.zero,
    ).animate(
      CurvedAnimation(
        parent: _entranceController,
        curve: Curves.easeOutCubic,
      ),
    );

    _transformController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2400),
    )..repeat(reverse: true);

    _entranceController.forward();
  }

  @override
  void dispose() {
    _pageController.dispose();
    _entranceController.dispose();
    _transformController.dispose();
    super.dispose();
  }

  void _goToPage(int index) {
    if (index < 0 || index >= _kPages.length) return;
    _pageController.animateToPage(
      index,
      duration: const Duration(milliseconds: 360),
      curve: Curves.easeInOutCubic,
    );
  }

  void _handleNext() {
    if (_isLastPage) {
      widget.onComplete();
    } else {
      _goToPage(_currentPage + 1);
    }
  }

  void _handleBack() {
    if (!_isFirstPage) {
      _goToPage(_currentPage - 1);
    }
  }

  List<_OnboardingPageData> _pages(AppLocalizations l10n) => [
        _OnboardingPageData(
          title: l10n.onboardingTitle1,
          description: l10n.onboardingDesc1,
        ),
        _OnboardingPageData(
          title: l10n.onboardingTitle2,
          description: l10n.onboardingDesc2,
        ),
        _OnboardingPageData(
          title: l10n.onboardingTitle3,
          description: l10n.onboardingDesc3,
        ),
        _OnboardingPageData(
          title: l10n.onboardingTitle4,
          description: l10n.onboardingDesc4,
        ),
      ];

  @override
  Widget build(BuildContext context) {
    final palette = _OnboardingPalette.of(context);
    final l10n = AppLocalizations.of(context);
    final pages = _pages(l10n);
    return Scaffold(
      backgroundColor: palette.background,
      body: SafeArea(
        child: FadeTransition(
          opacity: _fadeAnimation,
          child: SlideTransition(
            position: _slideAnimation,
            child: Column(
              children: [
                _buildTopBar(palette),
                Expanded(
                  child: PageView.builder(
                    controller: _pageController,
                    physics: const BouncingScrollPhysics(),
                    itemCount: pages.length,
                    onPageChanged: (index) {
                      setState(() => _currentPage = index);
                    },
                    itemBuilder: (context, index) {
                      return _OnboardingPageView(
                        pageIndex: index,
                        data: pages[index],
                        transformAnimation: _transformController,
                      );
                    },
                  ),
                ),
                _buildBottomControls(palette),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildTopBar(_OnboardingPalette palette) {
    final l10n = AppLocalizations.of(context);
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          AnimatedOpacity(
            opacity: _isLastPage ? 0.0 : 1.0,
            duration: const Duration(milliseconds: 220),
            child: IgnorePointer(
              ignoring: _isLastPage,
              child: _PressScaleButton(
                onTap: widget.onComplete,
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                  child: Text(
                    l10n.commonSkip,
                    style: TextStyle(
                      color: palette.textSecondary,
                      fontSize: 15,
                      fontWeight: FontWeight.w500,
                      fontFamilyFallback: _kFontFallback,
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBottomControls(_OnboardingPalette palette) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(24, 8, 24, 20),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          _PageIndicator(
            count: _kPages.length,
            currentIndex: _currentPage,
          ),
          const SizedBox(height: 24),
          AnimatedSwitcher(
            duration: const Duration(milliseconds: 240),
            switchInCurve: Curves.easeOutCubic,
            switchOutCurve: Curves.easeInCubic,
            child: _isLastPage
                ? _buildGetStartedButton(palette)
                : _buildNavigationRow(palette),
          ),
        ],
      ),
    );
  }

  Widget _buildNavigationRow(_OnboardingPalette palette) {
    final l10n = AppLocalizations.of(context);
    return Row(
      key: const ValueKey('nav_row'),
      children: [
        AnimatedOpacity(
          opacity: _isFirstPage ? 0.0 : 1.0,
          duration: const Duration(milliseconds: 200),
          child: IgnorePointer(
            ignoring: _isFirstPage,
            child: _PressScaleButton(
              onTap: _handleBack,
              child: Container(
                height: 52,
                padding: const EdgeInsets.symmetric(horizontal: 22),
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: palette.surface,
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(color: palette.border),
                ),
                child: Text(
                  l10n.commonBack,
                  style: TextStyle(
                    color: palette.textPrimary,
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                    fontFamilyFallback: _kFontFallback,
                  ),
                ),
              ),
            ),
          ),
        ),
        const Spacer(),
        _PressScaleButton(
          onTap: _handleNext,
          child: Container(
            height: 52,
            padding: const EdgeInsets.symmetric(horizontal: 30),
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: palette.accent,
              borderRadius: BorderRadius.circular(14),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  l10n.commonNext,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                    fontFamilyFallback: _kFontFallback,
                  ),
                ),
                const SizedBox(width: 6),
                const Icon(
                  Icons.arrow_forward_rounded,
                  color: Colors.white,
                  size: 18,
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildGetStartedButton(_OnboardingPalette palette) {
    final l10n = AppLocalizations.of(context);
    return _PressScaleButton(
      key: const ValueKey('get_started_btn'),
      onTap: widget.onComplete,
      child: Container(
        width: double.infinity,
        height: 54,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: palette.accent,
          borderRadius: BorderRadius.circular(14),
        ),
        child: Text(
          l10n.onboardingGetStarted,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 16,
            fontWeight: FontWeight.w600,
            letterSpacing: -0.2,
            fontFamilyFallback: _kFontFallback,
          ),
        ),
      ),
    );
  }
}

class _OnboardingPageView extends StatelessWidget {
  final int pageIndex;
  final _OnboardingPageData data;
  final Animation<double> transformAnimation;

  const _OnboardingPageView({
    required this.pageIndex,
    required this.data,
    required this.transformAnimation,
  });

  @override
  Widget build(BuildContext context) {
    final palette = _OnboardingPalette.of(context);
    return LayoutBuilder(
      builder: (context, constraints) {
        final double maxHeight = constraints.maxHeight;
        final double visualHeight = (maxHeight * 0.54).clamp(210.0, 340.0);

        return SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: ConstrainedBox(
            constraints: BoxConstraints(minHeight: maxHeight),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const SizedBox(height: 8),
                SizedBox(
                  height: visualHeight,
                  width: double.infinity,
                  child: _buildVisual(),
                ),
                const SizedBox(height: 32),
                Text(
                  data.title,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: palette.textPrimary,
                    fontSize: 27,
                    fontWeight: FontWeight.w700,
                    letterSpacing: -0.5,
                    height: 1.2,
                    fontFamilyFallback: _kFontFallback,
                  ),
                ),
                const SizedBox(height: 12),
                ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 320),
                  child: Text(
                    data.description,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: palette.textSecondary,
                      fontSize: 15,
                      fontWeight: FontWeight.w400,
                      height: 1.45,
                      fontFamilyFallback: _kFontFallback,
                    ),
                  ),
                ),
                const SizedBox(height: 16),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildVisual() {
    switch (pageIndex) {
      case 0:
        return const _VisualCard(child: _EditorOverviewIllustration());
      case 1:
        return _VisualCard(
          child: _ToolsTransformIllustration(animation: transformAnimation),
        );
      case 2:
        return const _VisualCard(child: _FilesWorkspaceIllustration());
      default:
        return const _VisualCard(child: _ReadyWorkspaceIllustration());
    }
  }
}

class _VisualCard extends StatelessWidget {
  final Widget child;

  const _VisualCard({required this.child});

  @override
  Widget build(BuildContext context) {
    final palette = _OnboardingPalette.of(context);
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: palette.surface,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(
          color: palette.border,
          width: 1,
        ),
      ),
      child: child,
    );
  }
}

class _EditorOverviewIllustration extends StatelessWidget {
  const _EditorOverviewIllustration();

  @override
  Widget build(BuildContext context) {
    final palette = _OnboardingPalette.of(context);
    return Stack(
      clipBehavior: Clip.none,
      children: [
        Center(
          child: Container(
            width: double.infinity,
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: palette.surfaceSecondary,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: palette.subtleBorder),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    _dot(const Color(0xFFFF5F56)),
                    const SizedBox(width: 6),
                    _dot(const Color(0xFFFFBD2E)),
                    const SizedBox(width: 6),
                    _dot(const Color(0xFF27C93F)),
                    const SizedBox(width: 12),
                    Text(
                      'project.json',
                      style: AppTheme.mono(
                        size: 11,
                        color: palette.textSecondary,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 14),
                Text.rich(
                  TextSpan(
                    style: AppTheme.mono(size: 12.5, height: 1.55),
                    children: [
                      TextSpan(
                        text: '{\n',
                        style: TextStyle(color: palette.syntaxPunctuation),
                      ),
                      const TextSpan(text: '  '),
                      TextSpan(
                        text: '"name"',
                        style: TextStyle(color: palette.syntaxKey),
                      ),
                      TextSpan(
                        text: ': ',
                        style: TextStyle(color: palette.syntaxPunctuation),
                      ),
                      TextSpan(
                        text: '"json-editor"',
                        style: TextStyle(color: palette.syntaxString),
                      ),
                      TextSpan(
                        text: ',\n  ',
                        style: TextStyle(color: palette.syntaxPunctuation),
                      ),
                      TextSpan(
                        text: '"version"',
                        style: TextStyle(color: palette.syntaxKey),
                      ),
                      TextSpan(
                        text: ': ',
                        style: TextStyle(color: palette.syntaxPunctuation),
                      ),
                      TextSpan(
                        text: '2.4',
                        style: TextStyle(color: palette.syntaxNumber),
                      ),
                      TextSpan(
                        text: ',\n  ',
                        style: TextStyle(color: palette.syntaxPunctuation),
                      ),
                      TextSpan(
                        text: '"fast"',
                        style: TextStyle(color: palette.syntaxKey),
                      ),
                      TextSpan(
                        text: ': ',
                        style: TextStyle(color: palette.syntaxPunctuation),
                      ),
                      TextSpan(
                        text: 'true',
                        style: TextStyle(color: palette.syntaxBool),
                      ),
                      TextSpan(
                        text: '\n}',
                        style: TextStyle(color: palette.syntaxPunctuation),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
        const Positioned(
          top: -4,
          right: 4,
          child: _CodePill(label: '{ }'),
        ),
        const Positioned(
          bottom: 2,
          left: -2,
          child: _CodePill(label: '"key"'),
        ),
        const Positioned(
          bottom: 20,
          right: -4,
          child: _CodePill(label: '[]', accent: true),
        ),
      ],
    );
  }

  Widget _dot(Color color) {
    return Container(
      width: 8,
      height: 8,
      decoration: BoxDecoration(color: color, shape: BoxShape.circle),
    );
  }
}

class _CodePill extends StatelessWidget {
  final String label;
  final bool accent;

  const _CodePill({required this.label, this.accent = false});

  @override
  Widget build(BuildContext context) {
    final palette = _OnboardingPalette.of(context);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: accent ? palette.accent.withValues(alpha: 0.16) : palette.pillBg,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(
          color: accent
              ? palette.accent.withValues(alpha: 0.45)
              : palette.subtleBorder,
        ),
      ),
      child: Text(
        label,
        style: AppTheme.mono(
          size: 11,
          weight: FontWeight.w600,
          color: accent ? palette.accent : palette.textPrimary,
        ),
      ),
    );
  }
}

class _ToolsTransformIllustration extends StatelessWidget {
  final Animation<double> animation;

  const _ToolsTransformIllustration({required this.animation});

  @override
  Widget build(BuildContext context) {
    final palette = _OnboardingPalette.of(context);
    final l10n = AppLocalizations.of(context);
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Wrap(
          spacing: 8,
          runSpacing: 8,
          alignment: WrapAlignment.center,
          children: [
            _ActionChip(label: l10n.commonFormat, active: true),
            _ActionChip(label: l10n.commonValidate),
            _ActionChip(label: l10n.onboardingChipBeautify),
            _ActionChip(label: l10n.commonMinify),
          ],
        ),
        const SizedBox(height: 18),
        AnimatedBuilder(
          animation: animation,
          builder: (context, _) {
            final bool showFormatted = animation.value >= 0.45;
            return Container(
              width: double.infinity,
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: palette.surfaceSecondary,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(
                  color: showFormatted
                      ? palette.accent.withValues(alpha: 0.35)
                      : palette.subtleBorder,
                ),
              ),
              child: AnimatedSwitcher(
                duration: const Duration(milliseconds: 350),
                switchInCurve: Curves.easeOutCubic,
                switchOutCurve: Curves.easeInCubic,
                child: showFormatted
                    ? Align(
                        key: const ValueKey('formatted'),
                        alignment: Alignment.centerLeft,
                        child: Text(
                          '{\n  "theme": "dark",\n  "valid": true,\n  "lines": 4\n}',
                          style: AppTheme.mono(
                            size: 12,
                            color: palette.syntaxKey,
                            height: 1.5,
                          ),
                        ),
                      )
                    : Align(
                        key: const ValueKey('compact'),
                        alignment: Alignment.centerLeft,
                        child: Text(
                          '{"theme":"dark","valid":true,"lines":4}',
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: AppTheme.mono(
                            size: 11.5,
                            color: palette.textSecondary,
                            height: 1.5,
                          ),
                        ),
                      ),
              ),
            );
          },
        ),
      ],
    );
  }
}

class _ActionChip extends StatelessWidget {
  final String label;
  final bool active;

  const _ActionChip({required this.label, this.active = false});

  @override
  Widget build(BuildContext context) {
    final palette = _OnboardingPalette.of(context);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 6),
      decoration: BoxDecoration(
        color: active
            ? palette.accent.withValues(alpha: 0.16)
            : palette.surfaceSecondary,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: active
              ? palette.accent.withValues(alpha: 0.45)
              : palette.subtleBorder,
        ),
      ),
      child: Text(
        label,
        style: TextStyle(
          color: active ? palette.accent : palette.textSecondary,
          fontSize: 12,
          fontWeight: FontWeight.w500,
          fontFamilyFallback: _kFontFallback,
        ),
      ),
    );
  }
}

class _FilesWorkspaceIllustration extends StatelessWidget {
  const _FilesWorkspaceIllustration();

  @override
  Widget build(BuildContext context) {
    final palette = _OnboardingPalette.of(context);
    return Stack(
      alignment: Alignment.center,
      children: [
        Transform.translate(
          offset: const Offset(0, -34),
          child: Transform.scale(
            scale: 0.9,
            child: _FileCard(
              name: 'schema.json',
              subtitle: '2.1 KB · Folder',
              icon: Icons.folder_rounded,
              iconColor: palette.syntaxNumber,
              opacity: 0.65,
            ),
          ),
        ),
        Transform.translate(
          offset: const Offset(0, -10),
          child: Transform.scale(
            scale: 0.95,
            child: _FileCard(
              name: 'data.json',
              subtitle: '14.8 KB · Updated today',
              icon: Icons.data_object_rounded,
              iconColor: palette.syntaxString,
              opacity: 0.85,
            ),
          ),
        ),
        Transform.translate(
          offset: const Offset(0, 18),
          child: _FileCard(
            name: 'config.json',
            subtitle: '4.3 KB · Ready to edit',
            icon: Icons.description_rounded,
            iconColor: palette.accent,
            highlighted: true,
          ),
        ),
      ],
    );
  }
}

class _FileCard extends StatelessWidget {
  final String name;
  final String subtitle;
  final IconData icon;
  final Color iconColor;
  final bool highlighted;
  final double opacity;

  const _FileCard({
    required this.name,
    required this.subtitle,
    required this.icon,
    required this.iconColor,
    this.highlighted = false,
    this.opacity = 1.0,
  });

  @override
  Widget build(BuildContext context) {
    final palette = _OnboardingPalette.of(context);
    return Opacity(
      opacity: opacity,
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
        decoration: BoxDecoration(
          color: palette.surfaceSecondary,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: highlighted
                ? palette.accent.withValues(alpha: 0.45)
                : palette.subtleBorder,
          ),
        ),
        child: Row(
          children: [
            Container(
              width: 38,
              height: 38,
              decoration: BoxDecoration(
                color: iconColor.withValues(alpha: 0.16),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(icon, color: iconColor, size: 20),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    name,
                    style: AppTheme.mono(
                      size: 13,
                      weight: FontWeight.w600,
                      color: palette.textPrimary,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    subtitle,
                    style: TextStyle(
                      color: palette.textSecondary,
                      fontSize: 12,
                      fontFamilyFallback: _kFontFallback,
                    ),
                  ),
                ],
              ),
            ),
            if (highlighted)
              Icon(
                Icons.chevron_right_rounded,
                color: palette.textSecondary,
                size: 20,
              ),
          ],
        ),
      ),
    );
  }
}

class _ReadyWorkspaceIllustration extends StatelessWidget {
  const _ReadyWorkspaceIllustration();

  @override
  Widget build(BuildContext context) {
    final palette = _OnboardingPalette.of(context);
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: palette.surfaceSecondary,
            borderRadius: BorderRadius.circular(18),
            border: Border.all(
              color: palette.accent.withValues(alpha: 0.4),
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Text(
                    'workspace.json',
                    style: AppTheme.mono(
                      size: 12,
                      weight: FontWeight.w600,
                      color: palette.textPrimary,
                    ),
                  ),
                  const Spacer(),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: palette.success.withValues(alpha: 0.16),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          Icons.check_circle_rounded,
                          color: palette.success,
                          size: 13,
                        ),
                        const SizedBox(width: 4),
                        Text(
                          'Ready',
                          style: TextStyle(
                            color: palette.success,
                            fontSize: 11,
                            fontWeight: FontWeight.w600,
                            fontFamilyFallback: _kFontFallback,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Text.rich(
                TextSpan(
                  style: AppTheme.mono(size: 12, height: 1.55),
                  children: [
                    TextSpan(
                      text: '{\n  ',
                      style: TextStyle(color: palette.syntaxPunctuation),
                    ),
                    TextSpan(
                      text: '"status"',
                      style: TextStyle(color: palette.syntaxKey),
                    ),
                    TextSpan(
                      text: ': ',
                      style: TextStyle(color: palette.syntaxPunctuation),
                    ),
                    TextSpan(
                      text: '"verified"',
                      style: TextStyle(color: palette.syntaxString),
                    ),
                    TextSpan(
                      text: ',\n  ',
                      style: TextStyle(color: palette.syntaxPunctuation),
                    ),
                    TextSpan(
                      text: '"errors"',
                      style: TextStyle(color: palette.syntaxKey),
                    ),
                    TextSpan(
                      text: ': ',
                      style: TextStyle(color: palette.syntaxPunctuation),
                    ),
                    TextSpan(
                      text: '0',
                      style: TextStyle(color: palette.syntaxNumber),
                    ),
                    TextSpan(
                      text: '\n}',
                      style: TextStyle(color: palette.syntaxPunctuation),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 14),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          decoration: BoxDecoration(
            color: palette.accent.withValues(alpha: 0.14),
            borderRadius: BorderRadius.circular(20),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                Icons.bolt_rounded,
                color: palette.accent,
                size: 15,
              ),
              const SizedBox(width: 5),
              Text(
                'Everything is set up',
                style: TextStyle(
                  color: palette.accent,
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                  fontFamilyFallback: _kFontFallback,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _PageIndicator extends StatelessWidget {
  final int count;
  final int currentIndex;

  const _PageIndicator({
    required this.count,
    required this.currentIndex,
  });

  @override
  Widget build(BuildContext context) {
    final palette = _OnboardingPalette.of(context);
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(count, (index) {
        final bool isActive = index == currentIndex;
        return AnimatedContainer(
          duration: const Duration(milliseconds: 240),
          curve: Curves.easeOutCubic,
          margin: const EdgeInsets.symmetric(horizontal: 4),
          height: 6,
          width: isActive ? 24 : 6,
          decoration: BoxDecoration(
            color: isActive ? palette.accent : palette.inactiveDot,
            borderRadius: BorderRadius.circular(99),
          ),
        );
      }),
    );
  }
}

class _PressScaleButton extends StatefulWidget {
  final VoidCallback onTap;
  final Widget child;

  const _PressScaleButton({
    super.key,
    required this.onTap,
    required this.child,
  });

  @override
  State<_PressScaleButton> createState() => _PressScaleButtonState();
}

class _PressScaleButtonState extends State<_PressScaleButton> {
  bool _pressed = false;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTapDown: (_) => setState(() => _pressed = true),
      onTapUp: (_) {
        setState(() => _pressed = false);
        widget.onTap();
      },
      onTapCancel: () => setState(() => _pressed = false),
      child: AnimatedScale(
        scale: _pressed ? 0.96 : 1.0,
        duration: const Duration(milliseconds: 110),
        curve: Curves.easeOut,
        child: widget.child,
      ),
    );
  }
}
