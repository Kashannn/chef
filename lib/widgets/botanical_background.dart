import 'dart:math' as math;
import 'package:flutter/material.dart';
import '../theme/colors.dart';

class BotanicalBackground extends StatelessWidget {
  final Widget child;

  const BotanicalBackground({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        // Warm gradient base
        const Positioned.fill(
          child: DecoratedBox(
            decoration: BoxDecoration(gradient: AppColors.warmBackground),
          ),
        ),
        // Soft colored glow blobs for depth
        Positioned(
          top: -90,
          right: -80,
          child: _glowBlob(AppColors.primary.withOpacity(0.10), 260),
        ),
        Positioned(
          top: 200,
          left: -110,
          child: _glowBlob(AppColors.medinaGold.withOpacity(0.08), 240),
        ),
        Positioned(
          bottom: -60,
          right: -70,
          child: _glowBlob(AppColors.secondary.withOpacity(0.07), 240),
        ),
        // Botanical line illustrations
        Positioned.fill(
          child: CustomPaint(
            painter: BotanicalBackgroundCanvas(),
          ),
        ),
        Positioned.fill(child: child),
      ],
    );
  }

  Widget _glowBlob(Color color, double size) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: RadialGradient(
          colors: [color, color.withOpacity(0)],
        ),
      ),
    );
  }
}

class BotanicalBackgroundCanvas extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = AppColors.secondary.withOpacity(0.05)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.2
      ..strokeCap = StrokeCap.round;

    // Draw wavy organic grid background lines
    _drawWavyGrid(canvas, size);

    // Draw stylized rosemary/basil leaf illustrations in corners
    _drawLeafBranch(canvas, const Offset(0.85, 0.15), size, paint,
        angle: -math.pi / 4, scale: 0.8);
    _drawLeafBranch(canvas, const Offset(0.12, 0.82), size, paint,
        angle: 3 * math.pi / 4, scale: 0.95);
    _drawLeafBranch(canvas, const Offset(0.9, 0.6), size, paint,
        angle: -5 * math.pi / 6, scale: 0.7);
  }

  void _drawWavyGrid(Canvas canvas, Size size) {
    final wavePaint = Paint()
      ..color = AppColors.secondary.withOpacity(0.022)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.0;

    for (double y = 80.0; y < size.height; y += 120.0) {
      final path = Path();
      path.moveTo(0, y);
      for (double x = 0; x <= size.width; x += 10.0) {
        final double waveHeight =
            8.0 * math.sin((x / size.width) * 2 * math.pi + y);
        path.lineTo(x, y + waveHeight);
      }
      canvas.drawPath(path, wavePaint);
    }
  }

  void _drawLeafBranch(
      Canvas canvas, Offset relativePos, Size size, Paint paint,
      {required double angle, required double scale}) {
    canvas.save();
    final center = Offset(size.width * relativePos.dx, size.height * relativePos.dy);
    canvas.translate(center.dx, center.dy);
    canvas.rotate(angle);
    canvas.scale(scale);

    final stemPath = Path();
    stemPath.moveTo(0, 0);
    stemPath.quadraticBezierTo(40, -100, 30, -220);
    canvas.drawPath(stemPath, paint);

    _drawLeaf(canvas, const Offset(16, -60), -math.pi / 4, paint);
    _drawLeaf(canvas, const Offset(12, -60), -3 * math.pi / 4, paint);
    _drawLeaf(canvas, const Offset(28, -120), -math.pi / 4, paint);
    _drawLeaf(canvas, const Offset(23, -120), -3 * math.pi / 4, paint);
    _drawLeaf(canvas, const Offset(33, -180), -math.pi / 4, paint);
    _drawLeaf(canvas, const Offset(28, -180), -3 * math.pi / 4, paint);
    _drawLeaf(canvas, const Offset(30, -220), -math.pi / 2, paint);

    canvas.restore();
  }

  void _drawLeaf(Canvas canvas, Offset stemConnection, double angle, Paint paint) {
    canvas.save();
    canvas.translate(stemConnection.dx, stemConnection.dy);
    canvas.rotate(angle);

    final leaf = Path();
    leaf.moveTo(0, 0);
    leaf.quadraticBezierTo(25, -20, 45, 0);
    leaf.quadraticBezierTo(25, 20, 0, 0);
    canvas.drawPath(leaf, paint);

    final vein = Path();
    vein.moveTo(0, 0);
    vein.lineTo(35, 0);
    canvas.drawPath(vein, paint);

    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
