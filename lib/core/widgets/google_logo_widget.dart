import 'dart:math' as math;
import 'package:flutter/material.dart';

class GoogleLogoWidget extends StatelessWidget {
  final double size;

  const GoogleLogoWidget({super.key, this.size = 20.0});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size,
      height: size,
      child: CustomPaint(
        painter: _GoogleLogoPainter(),
      ),
    );
  }
}

class _GoogleLogoPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final double w = size.width;
    final double h = size.height;
    final double cx = w / 2;
    final double cy = h / 2;
    final double outerR = w / 2;
    final double innerR = w * 0.28;

    final Offset center = Offset(cx, cy);
    final Rect outerRect = Rect.fromCircle(center: center, radius: outerR);
    final Rect innerRect = Rect.fromCircle(center: center, radius: innerR);

    // Helper to draw a pie-slice segment clipped between inner and outer circles
    void drawSegment(double startDeg, double sweepDeg, Color color) {
      final double startRad = _degToRad(startDeg);
      final double sweepRad = _degToRad(sweepDeg);

      final Path path = Path();
      path.arcTo(outerRect, startRad, sweepRad, false);
      path.lineTo(
        cx + innerR * math.cos(startRad + sweepRad),
        cy + innerR * math.sin(startRad + sweepRad),
      );
      path.arcTo(innerRect, startRad + sweepRad, -sweepRad, false);
      path.close();

      canvas.drawPath(path, Paint()..color = color..style = PaintingStyle.fill);
    }

    // 1. Red (Top Arc: -140° to -35°, sweep 105°)
    drawSegment(-140, 105, const Color(0xFFEA4335));

    // 2. Yellow (Left Arc: -220° to -140°, sweep 80°)
    drawSegment(-220, 80, const Color(0xFFFBBC05));

    // 3. Green (Bottom Arc: 35° to 140°, sweep 105°)
    drawSegment(35, 105, const Color(0xFF34A853));

    // 4. Blue (Bottom-Right Arc: -35° to 35°, sweep 70°)
    drawSegment(-35, 70, const Color(0xFF4285F4));

    // 5. Blue Horizontal Bar
    final double barHeight = outerR - innerR;
    final Rect barRect = Rect.fromLTRB(
      cx,
      cy - barHeight / 2,
      w,
      cy + barHeight / 2,
    );
    canvas.drawRect(barRect, Paint()..color = const Color(0xFF4285F4)..style = PaintingStyle.fill);
  }

  double _degToRad(double deg) => deg * (math.pi / 180.0);

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
