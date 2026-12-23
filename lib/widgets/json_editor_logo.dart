import 'package:material_ui/material_ui.dart';

/// Reusable geometric vector logo for the JSON Editor brand.
/// Minimal, symmetrical `{ }` curly braces framing three structured JSON nodes
/// inside a matte dark rounded-square container with electric-blue accents.
class JsonEditorLogo extends StatelessWidget {
  final double size;
  final double shimmerProgress;

  const JsonEditorLogo({
    super.key,
    this.size = 44,
    this.shimmerProgress = 0.0,
  });

  @override
  Widget build(BuildContext context) {
    final radius = size * 0.27;
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: const Color(0xFF101014),
        borderRadius: BorderRadius.circular(radius),
        border: Border.all(
          color: const Color(0xFF25252B),
          width: 1.0,
        ),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(radius - 0.5),
        child: CustomPaint(
          painter: _JsonEditorLogoPainter(shimmerProgress: shimmerProgress),
        ),
      ),
    );
  }
}

class _JsonEditorLogoPainter extends CustomPainter {
  final double shimmerProgress;

  const _JsonEditorLogoPainter({this.shimmerProgress = 0.0});

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;

    final bracePaint = Paint()
      ..color = const Color(0xFFE5E7EB)
      ..style = PaintingStyle.stroke
      ..strokeWidth = w * 0.068
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round
      ..isAntiAlias = true;

    final braceTop = h * 0.25;
    final braceMid = h * 0.50;
    final braceBottom = h * 0.75;
    final elbow = w * 0.072;
    final tipOffset = w * 0.125;
    final curveDelta = h * 0.055;

    // Left curly brace {
    final leftAnchor = w * 0.305;
    final leftBrace = Path()
      ..moveTo(leftAnchor, braceTop)
      ..quadraticBezierTo(
        leftAnchor - elbow,
        braceTop,
        leftAnchor - elbow * 0.85,
        braceTop + curveDelta,
      )
      ..lineTo(leftAnchor - elbow * 0.85, braceMid - curveDelta)
      ..quadraticBezierTo(
        leftAnchor - elbow * 0.85,
        braceMid,
        leftAnchor - tipOffset,
        braceMid,
      )
      ..quadraticBezierTo(
        leftAnchor - elbow * 0.85,
        braceMid,
        leftAnchor - elbow * 0.85,
        braceMid + curveDelta,
      )
      ..lineTo(leftAnchor - elbow * 0.85, braceBottom - curveDelta)
      ..quadraticBezierTo(
        leftAnchor - elbow,
        braceBottom,
        leftAnchor,
        braceBottom,
      );
    canvas.drawPath(leftBrace, bracePaint);

    // Right curly brace }
    final rightAnchor = w * 0.695;
    final rightBrace = Path()
      ..moveTo(rightAnchor, braceTop)
      ..quadraticBezierTo(
        rightAnchor + elbow,
        braceTop,
        rightAnchor + elbow * 0.85,
        braceTop + curveDelta,
      )
      ..lineTo(rightAnchor + elbow * 0.85, braceMid - curveDelta)
      ..quadraticBezierTo(
        rightAnchor + elbow * 0.85,
        braceMid,
        rightAnchor + tipOffset,
        braceMid,
      )
      ..quadraticBezierTo(
        rightAnchor + elbow * 0.85,
        braceMid,
        rightAnchor + elbow * 0.85,
        braceMid + curveDelta,
      )
      ..lineTo(rightAnchor + elbow * 0.85, braceBottom - curveDelta)
      ..quadraticBezierTo(
        rightAnchor + elbow,
        braceBottom,
        rightAnchor,
        braceBottom,
      );
    canvas.drawPath(rightBrace, bracePaint);

    // Three symmetrical structured JSON nodes centered inside the braces
    final primaryNodePaint = Paint()
      ..color = const Color(0xFF3987FF)
      ..style = PaintingStyle.fill
      ..isAntiAlias = true;

    final secondaryNodePaint = Paint()
      ..color = const Color(0xFF3987FF).withValues(alpha: 0.78)
      ..style = PaintingStyle.fill
      ..isAntiAlias = true;

    final centerX = w * 0.50;
    final nodeHeight = h * 0.068;
    final nodeRadius = Radius.circular(nodeHeight * 0.5);

    // Top node
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromCenter(
          center: Offset(centerX, h * 0.37),
          width: w * 0.145,
          height: nodeHeight,
        ),
        nodeRadius,
      ),
      secondaryNodePaint,
    );

    // Center node (primary accent)
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromCenter(
          center: Offset(centerX, h * 0.50),
          width: w * 0.215,
          height: nodeHeight,
        ),
        nodeRadius,
      ),
      primaryNodePaint,
    );

    // Bottom node
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromCenter(
          center: Offset(centerX, h * 0.63),
          width: w * 0.145,
          height: nodeHeight,
        ),
        nodeRadius,
      ),
      secondaryNodePaint,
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
            Colors.white.withValues(alpha: 0.12),
            const Color(0xFF3987FF).withValues(alpha: 0.10),
            Colors.white.withValues(alpha: 0.0),
          ],
          stops: const [0.0, 0.45, 0.55, 1.0],
        ).createShader(Rect.fromLTWH(startX, 0, bandWidth, h));

      canvas.drawRect(Rect.fromLTWH(startX, 0, bandWidth, h), shimmerPaint);
    }
  }

  @override
  bool shouldRepaint(covariant _JsonEditorLogoPainter oldDelegate) {
    return oldDelegate.shimmerProgress != shimmerProgress;
  }
}
