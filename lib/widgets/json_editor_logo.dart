import 'package:material_ui/material_ui.dart';

/// Reusable geometric vector logo for the JSON Editor brand.
/// Combines a clean rounded document silhouette with centered `{ }` braces
/// on a refined deep-purple to rich-violet backdrop.
class JsonEditorLogo extends StatelessWidget {
  final double size;

  const JsonEditorLogo({super.key, this.size = 44});

  @override
  Widget build(BuildContext context) {
    final radius = size * 0.27;
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Color(0xFF7B57F5),
            Color(0xFF673DE6),
            Color(0xFF4B28C7),
          ],
          stops: [0.0, 0.55, 1.0],
        ),
        borderRadius: BorderRadius.circular(radius),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF4B28C7).withValues(alpha: 0.28),
            blurRadius: size * 0.32,
            offset: Offset(0, size * 0.12),
          ),
        ],
      ),
      child: CustomPaint(
        painter: _JsonDocLogoPainter(),
      ),
    );
  }
}

class _JsonDocLogoPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;

    // Subtle top inner lavender highlight
    final highlightPaint = Paint()
      ..color = const Color(0xFFEEE9FF).withValues(alpha: 0.16)
      ..style = PaintingStyle.stroke
      ..strokeWidth = w * 0.03;
    final outerRect = RRect.fromRectAndRadius(
      Rect.fromLTWH(w * 0.04, h * 0.04, w * 0.92, h * 0.92),
      Radius.circular(w * 0.24),
    );
    canvas.drawRRect(outerRect, highlightPaint);

    // Clean folded document silhouette in white
    final docLeft = w * 0.22;
    final docRight = w * 0.78;
    final docTop = h * 0.17;
    final docBottom = h * 0.83;
    final fold = w * 0.16;
    final corner = w * 0.07;

    final docPath = Path()
      ..moveTo(docLeft + corner, docTop)
      ..lineTo(docRight - fold, docTop)
      ..lineTo(docRight, docTop + fold)
      ..lineTo(docRight, docBottom - corner)
      ..quadraticBezierTo(docRight, docBottom, docRight - corner, docBottom)
      ..lineTo(docLeft + corner, docBottom)
      ..quadraticBezierTo(docLeft, docBottom, docLeft, docBottom - corner)
      ..lineTo(docLeft, docTop + corner)
      ..quadraticBezierTo(docLeft, docTop, docLeft + corner, docTop)
      ..close();

    final docPaint = Paint()
      ..color = Colors.white.withValues(alpha: 0.96)
      ..style = PaintingStyle.fill;
    canvas.drawPath(docPath, docPaint);

    // Subtle folded corner flap
    final foldPath = Path()
      ..moveTo(docRight - fold, docTop)
      ..lineTo(docRight - fold, docTop + fold - w * 0.02)
      ..quadraticBezierTo(
        docRight - fold,
        docTop + fold,
        docRight - fold + w * 0.02,
        docTop + fold,
      )
      ..lineTo(docRight, docTop + fold)
      ..close();

    final foldPaint = Paint()
      ..color = const Color(0xFFDDD4FF)
      ..style = PaintingStyle.fill;
    canvas.drawPath(foldPath, foldPaint);

    // Crisp geometric { } curly braces inside document
    final bracePaint = Paint()
      ..color = const Color(0xFF4B28C7)
      ..style = PaintingStyle.stroke
      ..strokeWidth = w * 0.062
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    final braceTop = h * 0.42;
    final braceMid = h * 0.56;
    final braceBottom = h * 0.70;

    // Left brace {
    final leftX = w * 0.43;
    final leftPath = Path()
      ..moveTo(leftX, braceTop)
      ..quadraticBezierTo(leftX - w * 0.07, braceTop, leftX - w * 0.06, braceMid - h * 0.04)
      ..quadraticBezierTo(leftX - w * 0.06, braceMid, leftX - w * 0.11, braceMid)
      ..quadraticBezierTo(leftX - w * 0.06, braceMid, leftX - w * 0.06, braceMid + h * 0.04)
      ..quadraticBezierTo(leftX - w * 0.07, braceBottom, leftX, braceBottom);
    canvas.drawPath(leftPath, bracePaint);

    // Right brace }
    final rightX = w * 0.57;
    final rightPath = Path()
      ..moveTo(rightX, braceTop)
      ..quadraticBezierTo(rightX + w * 0.07, braceTop, rightX + w * 0.06, braceMid - h * 0.04)
      ..quadraticBezierTo(rightX + w * 0.06, braceMid, rightX + w * 0.11, braceMid)
      ..quadraticBezierTo(rightX + w * 0.06, braceMid, rightX + w * 0.06, braceMid + h * 0.04)
      ..quadraticBezierTo(rightX + w * 0.07, braceBottom, rightX, braceBottom);
    canvas.drawPath(rightPath, bracePaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
