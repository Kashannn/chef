import 'dart:math' as math;
import 'package:flutter/material.dart';
import '../theme/colors.dart';

// ==========================================
// 1. VIRTUAL COOKING POT PAINTER
// ==========================================
class VirtualCookingPotPainter extends CustomPainter {
  final bool isHovered;
  final Color glowColor;
  final double steamAnimationValue;

  VirtualCookingPotPainter({
    required this.isHovered,
    required this.glowColor,
    required this.steamAnimationValue,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final width = size.width;
    final height = size.height;

    // Outer Glow if hovered/active
    if (isHovered) {
      final glowPaint = Paint()
        ..color = glowColor.withOpacity(0.3)
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 20.0);
      canvas.drawCircle(center, width * 0.38, glowPaint);
    }

    // Draw Steam rising from the pot
    if (isHovered) {
      _drawSteam(canvas, center, width, steamAnimationValue);
    }

    // Main pot drawing parameters
    final potWidth = width * 0.65;
    final potHeight = height * 0.45;
    final potTop = center.dy - potHeight / 3;
    final potBottom = center.dy + potHeight * 2 / 3;
    final potLeft = center.dx - potWidth / 2;
    final potRight = center.dx + potWidth / 2;

    // 1. Draw Side Handles
    final handlePaint = Paint()
      ..color = AppColors.textPrimary
      ..style = PaintingStyle.stroke
      ..strokeWidth = 6.0
      ..strokeCap = StrokeCap.round;

    // Left Handle
    final leftHandlePath = Path()
      ..moveTo(potLeft + 2, potTop + potHeight * 0.25)
      ..cubicTo(potLeft - 25, potTop + potHeight * 0.1, potLeft - 25, potTop + potHeight * 0.5, potLeft + 2, potTop + potHeight * 0.35);
    canvas.drawPath(leftHandlePath, handlePaint);

    // Right Handle
    final rightHandlePath = Path()
      ..moveTo(potRight - 2, potTop + potHeight * 0.25)
      ..cubicTo(potRight + 25, potTop + potHeight * 0.1, potRight + 25, potTop + potHeight * 0.5, potRight - 2, potTop + potHeight * 0.35);
    canvas.drawPath(rightHandlePath, handlePaint);

    // 2. Draw Pot Body
    final potBodyPaint = Paint()
      ..color = AppColors.primary.withOpacity(0.9)
      ..style = PaintingStyle.fill;

    final potBorderPaint = Paint()
      ..color = AppColors.textPrimary
      ..style = PaintingStyle.stroke
      ..strokeWidth = 4.0;

    final potBodyPath = Path();
    potBodyPath.moveTo(potLeft, potTop);
    // Left edge curves down
    potBodyPath.quadraticBezierTo(potLeft - 4, potBottom - potHeight * 0.3, potLeft + 24, potBottom);
    // Bottom flat-ish curve
    potBodyPath.quadraticBezierTo(center.dx, potBottom + 10, potRight - 24, potBottom);
    // Right edge curves up
    potBodyPath.quadraticBezierTo(potRight + 4, potBottom - potHeight * 0.3, potRight, potTop);
    potBodyPath.close();

    // Fill and Outline pot body
    canvas.drawPath(potBodyPath, potBodyPaint);
    canvas.drawPath(potBodyPath, potBorderPaint);

    // 3. Draw Rim
    final rimPaint = Paint()
      ..color = AppColors.border
      ..style = PaintingStyle.fill;
    
    final rimRect = RRect.fromRectAndRadius(
      Rect.fromLTRB(potLeft - 6, potTop - 8, potRight + 6, potTop + 4),
      const Radius.circular(6.0),
    );
    canvas.drawRRect(rimRect, rimPaint);
    canvas.drawRRect(rimRect, potBorderPaint);

    // 4. Draw Accent Band (organic styling)
    final accentPaint = Paint()
      ..color = AppColors.border.withOpacity(0.4)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3.0;

    final accentPath = Path()
      ..moveTo(potLeft + 15, potTop + potHeight * 0.3)
      ..quadraticBezierTo(center.dx, potTop + potHeight * 0.3 + 12, potRight - 15, potTop + potHeight * 0.3);
    canvas.drawPath(accentPath, accentPaint);

    // 5. Draw Lid (if not hovering or just slightly sitting above)
    final lidOffset = isHovered ? -15.0 : -2.0;
    _drawLid(canvas, center, potWidth, potTop, lidOffset, potBorderPaint);
  }

  void _drawLid(Canvas canvas, Offset center, double potWidth, double potTop, double lidOffset, Paint borderPaint) {
    canvas.save();
    canvas.translate(0, lidOffset);

    final lidPaint = Paint()
      ..color = AppColors.border
      ..style = PaintingStyle.fill;

    // Lid Base Oval
    final lidRect = Rect.fromLTRB(center.dx - potWidth / 2 - 4, potTop - 20, center.dx + potWidth / 2 + 4, potTop - 8);
    canvas.drawOval(lidRect, lidPaint);
    canvas.drawOval(lidRect, borderPaint);

    // Lid Handle
    final handlePath = Path()
      ..moveTo(center.dx - 20, potTop - 20)
      ..cubicTo(center.dx - 15, potTop - 38, center.dx + 15, potTop - 38, center.dx + 20, potTop - 20);
    canvas.drawPath(handlePath, borderPaint);

    canvas.restore();
  }

  void _drawSteam(Canvas canvas, Offset center, double width, double animValue) {
    final steamPaint = Paint()
      ..color = AppColors.border.withOpacity(0.2)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3.0
      ..strokeCap = StrokeCap.round;

    final double startY = center.dy - height * 0.22;
    for (int i = -1; i <= 1; i++) {
      final double offset = i * (width * 0.12);
      final double xPos = center.dx + offset;
      
      final path = Path();
      path.moveTo(xPos, startY);
      
      // Compute wavy path based on animation value
      final double wave1 = 12 * math.sin((animValue * 2 * math.pi) + (i * 1.5));
      final double wave2 = 8 * math.cos((animValue * 2 * math.pi) + (i * 2.0));
      
      path.cubicTo(
        xPos + wave1, startY - 25,
        xPos - wave2, startY - 55,
        xPos + wave1 / 2, startY - 80
      );
      
      canvas.drawPath(path, steamPaint);
    }
  }

  // Get exact bounding size for matching clicks/drags in custom paint
  double get height => 160.0;

  @override
  bool shouldRepaint(covariant VirtualCookingPotPainter oldDelegate) {
    return oldDelegate.isHovered != isHovered ||
           oldDelegate.glowColor != glowColor ||
           oldDelegate.steamAnimationValue != steamAnimationValue;
  }
}

// ==========================================
// 2. CONCENTRIC SEGMENT TIMER GAUGE
// ==========================================
class SegmentTimerGaugePainter extends CustomPainter {
  final double prepProgress; // Prep: 0.0 to 1.0 (10 mins)
  final double cookProgress; // Cook: 0.0 to 1.0 (20 mins)
  final double restProgress; // Rest: 0.0 to 1.0 (5 mins)

  SegmentTimerGaugePainter({
    required this.prepProgress,
    required this.cookProgress,
    required this.restProgress,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final maxRadius = size.width / 2 - 12;
    const strokeW = 10.0;
    const ringSpacing = 16.0;

    // 1. Prep Ring (Emerald/Secondary Green)
    _drawConcentricRing(
      canvas,
      center,
      maxRadius,
      strokeW,
      prepProgress,
      const Color(0xFF10B981), // Emerald
    );

    // 2. Cook Ring (Fresh Basil / Green)
    _drawConcentricRing(
      canvas,
      center,
      maxRadius - ringSpacing,
      strokeW,
      cookProgress,
      AppColors.secondary, // Basil Green
    );

    // 3. Rest Ring (Terracotta / Coral Accent)
    _drawConcentricRing(
      canvas,
      center,
      maxRadius - (2 * ringSpacing),
      strokeW,
      restProgress,
      AppColors.primary, // Terracotta
    );
  }

  void _drawConcentricRing(
    Canvas canvas,
    Offset center,
    double radius,
    double strokeWidth,
    double progress,
    Color color,
  ) {
    // Background track
    final trackPaint = Paint()
      ..color = color.withOpacity(0.12)
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth;

    canvas.drawCircle(center, radius, trackPaint);

    // Active arc
    final activePaint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.round;

    final double sweepAngle = 2 * math.pi * progress.clamp(0.0, 1.0);
    // Draw starting from top (-pi / 2)
    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius),
      -math.pi / 2,
      sweepAngle,
      false,
      activePaint,
    );
  }

  @override
  bool shouldRepaint(covariant SegmentTimerGaugePainter oldDelegate) {
    return oldDelegate.prepProgress != prepProgress ||
           oldDelegate.cookProgress != cookProgress ||
           oldDelegate.restProgress != restProgress;
  }
}

// ==========================================
// 3. MINI SPARKLINE PAINTER
// ==========================================
class MiniSparklinePainter extends CustomPainter {
  final List<double> dataPoints;
  final Color lineColor;
  final bool showFill;

  MiniSparklinePainter({
    required this.dataPoints,
    required this.lineColor,
    this.showFill = true,
  });

  @override
  void paint(Canvas canvas, Size size) {
    if (dataPoints.length < 2) return;

    final paint = Paint()
      ..color = lineColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.5
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    final path = Path();
    final double stepX = size.width / (dataPoints.length - 1);
    final double maxVal = dataPoints.reduce(math.max);
    final double minVal = dataPoints.reduce(math.min);
    final double valueRange = maxVal - minVal == 0 ? 1.0 : maxVal - minVal;

    // Convert values to drawing points (Y is inverted in canvas)
    List<Offset> points = [];
    for (int i = 0; i < dataPoints.length; i++) {
      final double x = i * stepX;
      // Normalize value and scale to height (leaving padding at top/bottom)
      final double normalized = (dataPoints[i] - minVal) / valueRange;
      final double y = size.height - (normalized * (size.height - 12.0) + 6.0);
      points.add(Offset(x, y));
    }

    // Generate smooth bezier curve path
    path.moveTo(points[0].dx, points[0].dy);
    for (int i = 0; i < points.length - 1; i++) {
      final p0 = points[i];
      final p1 = points[i + 1];
      final controlX = (p0.dx + p1.dx) / 2;
      path.cubicTo(controlX, p0.dy, controlX, p1.dy, p1.dx, p1.dy);
    }

    // Draw the gradient fill under the line
    if (showFill) {
      final fillPath = Path.from(path);
      fillPath.lineTo(size.width, size.height);
      fillPath.lineTo(0, size.height);
      fillPath.close();

      final fillPaint = Paint()
        ..shader = LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            lineColor.withOpacity(0.24),
            lineColor.withOpacity(0.0),
          ],
        ).createShader(Rect.fromLTWH(0, 0, size.width, size.height))
        ..style = PaintingStyle.fill;

      canvas.drawPath(fillPath, fillPaint);
    }

    // Draw the sparkline itself
    canvas.drawPath(path, paint);

    // Draw last point indicator node
    final nodePaint = Paint()
      ..color = lineColor
      ..style = PaintingStyle.fill;
    final nodeBorder = Paint()
      ..color = Colors.white
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.0;

    final lastPt = points.last;
    canvas.drawCircle(lastPt, 4.5, nodePaint);
    canvas.drawCircle(lastPt, 4.5, nodeBorder);
  }

  @override
  bool shouldRepaint(covariant MiniSparklinePainter oldDelegate) {
    return oldDelegate.dataPoints != dataPoints || oldDelegate.lineColor != lineColor;
  }
}
