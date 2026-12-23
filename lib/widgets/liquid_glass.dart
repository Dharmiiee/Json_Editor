import 'dart:ui';
import 'package:material_ui/material_ui.dart';
import '../theme/app_theme.dart';

/// Clean, minimal solid backdrop with no decorative blur circles or blobs.
class GlassBackdrop extends StatelessWidget {
  final Widget child;

  const GlassBackdrop({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return ColoredBox(
      color: context.colors.canvas,
      child: child,
    );
  }
}

/// Reusable frosted / liquid glass surface with subtle blur, hairline white
/// highlight border, and soft ambient shadow.
class GlassSurface extends StatelessWidget {
  final Widget child;
  final double borderRadius;
  final double blur;
  final Color? color;
  final Color? borderColor;
  final EdgeInsetsGeometry? padding;
  final double? width;
  final double? height;
  final bool showShadow;
  final Border? customBorder;

  const GlassSurface({
    super.key,
    required this.child,
    this.borderRadius = 16,
    this.blur = 14,
    this.color,
    this.borderColor,
    this.padding,
    this.width,
    this.height,
    this.showShadow = false,
    this.customBorder,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final fill = color ??
        (isDark
            ? const Color(0xFF1D202A).withValues(alpha: 0.78)
            : Colors.white.withValues(alpha: 0.88));
    final stroke = borderColor ??
        (isDark
            ? Colors.white.withValues(alpha: 0.08)
            : const Color(0xFFE5E6EE));

    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(borderRadius),
        boxShadow: showShadow
            ? [
                BoxShadow(
                  color: isDark
                      ? Colors.black.withValues(alpha: 0.24)
                      : const Color(0xFF20212A).withValues(alpha: 0.04),
                  blurRadius: 12,
                  offset: const Offset(0, 4),
                ),
              ]
            : null,
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(borderRadius),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: blur, sigmaY: blur),
          child: Container(
            padding: padding,
            decoration: BoxDecoration(
              color: fill,
              borderRadius: BorderRadius.circular(borderRadius),
              border: customBorder ?? Border.all(color: stroke, width: 0.8),
            ),
            child: child,
          ),
        ),
      ),
    );
  }
}

/// Restrained iOS-style translucent bar used for top headers and bottom bars.
class GlassBar extends StatelessWidget {
  final Widget child;
  final double blur;
  final bool topBorder;
  final bool bottomBorder;
  final Color? color;
  final EdgeInsetsGeometry? padding;

  const GlassBar({
    super.key,
    required this.child,
    this.blur = 18,
    this.topBorder = false,
    this.bottomBorder = false,
    this.color,
    this.padding,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final fill = color ??
        (isDark
            ? const Color(0xFF171A22).withValues(alpha: 0.84)
            : Colors.white.withValues(alpha: 0.82));
    final hairline = isDark
        ? Colors.white.withValues(alpha: 0.08)
        : const Color(0xFF20212A).withValues(alpha: 0.07);

    return ClipRect(
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: blur, sigmaY: blur),
        child: Container(
          padding: padding,
          decoration: BoxDecoration(
            color: fill,
            border: Border(
              top: topBorder ? BorderSide(color: hairline, width: 0.7) : BorderSide.none,
              bottom: bottomBorder ? BorderSide(color: hairline, width: 0.7) : BorderSide.none,
            ),
          ),
          child: child,
        ),
      ),
    );
  }
}

/// Compact dynamic iOS-style navigation header shared across screens.
class CompactGlassHeader extends StatelessWidget {
  final Widget? leading;
  final Widget title;
  final List<Widget> actions;
  final bool bottomBorder;

  const CompactGlassHeader({
    super.key,
    this.leading,
    required this.title,
    this.actions = const [],
    this.bottomBorder = true,
  });

  @override
  Widget build(BuildContext context) {
    final topPadding = MediaQuery.of(context).padding.top;
    return GlassBar(
      bottomBorder: bottomBorder,
      padding: EdgeInsets.fromLTRB(16, topPadding, 16, 0),
      child: SizedBox(
        height: 26,
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            if (leading != null) ...[
              leading!,
              const SizedBox(width: 8),
            ],
            Expanded(child: title),
            if (actions.isNotEmpty) ...[
              const SizedBox(width: 6),
              ...actions,
            ],
          ],
        ),
      ),
    );
  }
}

/// Minimal liquid-glass icon button with soft blue-white tint, thin white
/// border, and subtle scale/opacity press feedback.
class LiquidGlassIconButton extends StatefulWidget {
  final IconData icon;
  final VoidCallback onTap;
  final String? tooltip;
  final bool active;
  final double size;
  final double iconSize;

  const LiquidGlassIconButton({
    super.key,
    required this.icon,
    required this.onTap,
    this.tooltip,
    this.active = false,
    this.size = 30,
    this.iconSize = 17,
  });

  @override
  State<LiquidGlassIconButton> createState() => _LiquidGlassIconButtonState();
}

class _LiquidGlassIconButtonState extends State<LiquidGlassIconButton> {
  bool _pressed = false;

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    final fill = widget.active
        ? (isDark
            ? c.accent.withValues(alpha: 0.24)
            : c.accentSoft.withValues(alpha: 0.9))
        : (isDark
            ? const Color(0xFF222634).withValues(alpha: 0.72)
            : const Color(0xFFF3F6FC).withValues(alpha: 0.85));

    final borderColor = widget.active
        ? c.accentBorder.withValues(alpha: 0.55)
        : (isDark
            ? Colors.white.withValues(alpha: 0.12)
            : Colors.white.withValues(alpha: 0.95));

    final iconColor = widget.active ? c.accentInk : c.ink;

    Widget button = GestureDetector(
      onTapDown: (_) => setState(() => _pressed = true),
      onTapUp: (_) => setState(() => _pressed = false),
      onTapCancel: () => setState(() => _pressed = false),
      onTap: widget.onTap,
      behavior: HitTestBehavior.opaque,
      child: AnimatedScale(
        scale: _pressed ? 0.92 : 1.0,
        duration: const Duration(milliseconds: 110),
        curve: Curves.easeOut,
        child: AnimatedOpacity(
          opacity: _pressed ? 0.78 : 1.0,
          duration: const Duration(milliseconds: 110),
          child: Container(
            width: widget.size,
            height: widget.size,
            decoration: BoxDecoration(
              color: fill,
              borderRadius: BorderRadius.circular(9),
              border: Border.all(color: borderColor, width: 0.9),
              boxShadow: [
                BoxShadow(
                  color: isDark
                      ? Colors.black.withValues(alpha: 0.25)
                      : const Color(0xFF20212A).withValues(alpha: 0.05),
                  blurRadius: 8,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            alignment: Alignment.center,
            child: Icon(
              widget.icon,
              size: widget.iconSize,
              color: iconColor,
            ),
          ),
        ),
      ),
    );

    if (widget.tooltip != null && widget.tooltip!.isNotEmpty) {
      button = Tooltip(message: widget.tooltip!, child: button);
    }
    return button;
  }
}
