import 'package:flutter/material.dart';

class ShieldBorderPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final double w = size.width;
    final double h = size.height;

    final Paint borderPaint = Paint()
      ..color = const Color(0xFF2E2E2E)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3.0
      ..strokeJoin = StrokeJoin.miter;
    final Paint fillPaint = Paint()
      ..color = const Color(0xFFE6D5C1)
      ..style = PaintingStyle.fill;

    final Path path = Path()
      ..moveTo(w * 0.5, 0)
      ..lineTo(w, h * 0.18)
      ..lineTo(w, h * 0.58)
      ..quadraticBezierTo(w * 0.95, h * 0.85, w * 0.5, h * 0.98)
      ..quadraticBezierTo(w * 0.05, h * 0.85, 0, h * 0.58)
      ..lineTo(0, h * 0.18)
      ..close();

    canvas.drawPath(path, fillPaint);
    canvas.drawPath(path, borderPaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
