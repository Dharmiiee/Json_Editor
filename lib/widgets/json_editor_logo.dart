import 'package:material_ui/material_ui.dart';

/// Reusable geometric vector logo for the JSON Editor brand.
/// Minimal layered document silhouette with structured, indented data bars
/// inside a soft blue rounded-square badge that adapts to light and dark themes.
class JsonEditorLogo extends StatelessWidget {
  final double size;
  final double shimmerProgress;

  const JsonEditorLogo({
    super.key,
    this.size = 40,
    this.shimmerProgress = 0.0,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final radius = size * 0.28;

    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF1E2C3D) : const Color(0xFFEAF3FC),
        borderRadius: BorderRadius.circular(radius),
        border: Border.all(
          color: isDark ? const Color(0xFF2D4561) : const Color(0xFFCFE1F3),
          width: 1.0,
        ),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(radius - 0.5),
        child: CustomPaint(
          painter: _JsonEditorLogoPainter(
            isDark: isDark,
            shimmerProgress: shimmerProgress,
          ),
        ),
      ),
    );
  }
}

class _JsonEditorLogoPainter extends CustomPainter {
  final bool isDark;
  final double shimmerProgress;

  const _JsonEditorLogoPainter({
    required this.isDark,
    this.shimmerProgress = 0.0,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;

    final primaryBlue =
        isDark ? const Color(0xFF79ACE2) : const Color(0xFF225E9E);
    final midBlue =
        isDark ? const Color(0xFF5A91CC) : const Color(0xFF3978B8);
    final docSurface =
        isDark ? const Color(0xFF152030) : const Color(0xFFFFFFFF);
    final backLayerColor = isDark
        ? const Color(0xFF79ACE2).withValues(alpha: 0.20)
        : const Color(0xFF225E9E).withValues(alpha: 0.16);
    final foldColor = isDark
        ? const Color(0xFF79ACE2).withValues(alpha: 0.38)
        : const Color(0xFFBBD4EE);

    // Subtle offset back layer representing organized data layers
    final backRect = RRect.fromRectAndRadius(
      Rect.fromLTWH(w * 0.28, h * 0.22, w * 0.49, h * 0.58),
      Radius.circular(w * 0.09),
    );
    canvas.drawRRect(
      backRect,
      Paint()
        ..color = backLayerColor
        ..isAntiAlias = true,
    );

    // Main folded document silhouette
    final left = w * 0.22;
    final top = h * 0.18;
    final right = w * 0.72;
    final bottom = h * 0.79;
    final fold = w * 0.16;
    final r = w * 0.075;

    final docPath = Path()
      ..moveTo(left + r, top)
      ..lineTo(right - fold, top)
      ..lineTo(right, top + fold)
      ..lineTo(right, bottom - r)
      ..quadraticBezierTo(right, bottom, right - r, bottom)
      ..lineTo(left + r, bottom)
      ..quadraticBezierTo(left, bottom, left, bottom - r)
      ..lineTo(left, top + r)
      ..quadraticBezierTo(left, top, left + r, top)
      ..close();

    canvas.drawPath(
      docPath,
      Paint()
        ..color = docSurface
        ..style = PaintingStyle.fill
        ..isAntiAlias = true,
    );

    canvas.drawPath(
      docPath,
      Paint()
        ..color = primaryBlue
        ..style = PaintingStyle.stroke
        ..strokeWidth = (w * 0.042).clamp(1.2, 3.0)
        ..strokeJoin = StrokeJoin.round
        ..isAntiAlias = true,
    );

    // Folded corner triangle
    final foldPath = Path()
      ..moveTo(right - fold, top)
      ..lineTo(right - fold, top + fold - w * 0.025)
      ..quadraticBezierTo(
        right - fold,
        top + fold,
        right - fold + w * 0.025,
        top + fold,
      )
      ..lineTo(right, top + fold)
      ..close();

    canvas.drawPath(
      foldPath,
      Paint()
        ..color = foldColor
        ..style = PaintingStyle.fill
        ..isAntiAlias = true,
    );

    // Hierarchical structured data rows (nested JSON bars + node dot)
    final barHeight = h * 0.064;
    final barRadius = Radius.circular(barHeight * 0.5);
    final primaryBarPaint = Paint()
      ..color = primaryBlue
      ..isAntiAlias = true;
    final secondaryBarPaint = Paint()
      ..color = midBlue.withValues(alpha: 0.72)
      ..isAntiAlias = true;

    // Row 1: Root key bar
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(w * 0.30, h * 0.36, w * 0.23, barHeight),
        barRadius,
      ),
      primaryBarPaint,
    );

    // Row 2: Nested child node dot + indented bar
    canvas.drawCircle(
      Offset(w * 0.335, h * 0.50 + barHeight * 0.5),
      barHeight * 0.48,
      primaryBarPaint,
    );
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(w * 0.39, h * 0.50, w * 0.25, barHeight),
        barRadius,
      ),
      secondaryBarPaint,
    );

    // Row 3: Deeply indented value bar
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(w * 0.39, h * 0.635, w * 0.17, barHeight),
        barRadius,
      ),
      secondaryBarPaint,
    );

    // Optional subtle diagonal shimmer sweep for splash screen animation
    if (shimmerProgress > 0.0 && shimmerProgress < 1.0) {
      final bandWidth = w * 0.38;
      final startX = -bandWidth + (w + bandWidth * 2) * shimmerProgress;
      final shimmerPaint = Paint()
        ..shader = LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Colors.white.withValues(alpha: 0.0),
            Colors.white.withValues(alpha: isDark ? 0.12 : 0.32),
            primaryBlue.withValues(alpha: 0.12),
            Colors.white.withValues(alpha: 0.0),
          ],
          stops: const [0.0, 0.45, 0.55, 1.0],
        ).createShader(Rect.fromLTWH(startX, 0, bandWidth, h));

      canvas.drawRect(Rect.fromLTWH(startX, 0, bandWidth, h), shimmerPaint);
    }
  }

  @override
  bool shouldRepaint(covariant _JsonEditorLogoPainter oldDelegate) {
    return oldDelegate.isDark != isDark ||
        oldDelegate.shimmerProgress != shimmerProgress;
  }
}
