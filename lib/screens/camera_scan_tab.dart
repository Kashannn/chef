import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme/colors.dart';
import '../widgets/ui_components.dart';

class CameraScanTab extends StatefulWidget {
  const CameraScanTab({super.key});

  @override
  State<CameraScanTab> createState() => _CameraScanTabState();
}

class _CameraScanTabState extends State<CameraScanTab>
    with SingleTickerProviderStateMixin {
  late AnimationController _sweepController;
  bool _isScanning = false;
  double _zoomLevel = 2.0;

  @override
  void initState() {
    super.initState();
    _sweepController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 3),
    );
  }

  @override
  void dispose() {
    _sweepController.dispose();
    super.dispose();
  }

  void _startScanning() {
    setState(() => _isScanning = true);
    _sweepController.forward(from: 0.0).then((_) {
      if (mounted) {
        setState(() => _isScanning = false);
        _showResultsBottomSheet();
      }
    });
  }

  void _showResultsBottomSheet() {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      barrierColor: Colors.black.withOpacity(0.5),
      isScrollControlled: true,
      builder: (context) {
        return Container(
          padding: const EdgeInsets.fromLTRB(24, 16, 24, 28),
          decoration: const BoxDecoration(
            gradient: AppColors.warmBackground,
            borderRadius:
                BorderRadius.vertical(top: Radius.circular(32)),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Container(
                  width: 50,
                  height: 5,
                  decoration: BoxDecoration(
                    color: AppColors.border,
                    borderRadius: BorderRadius.circular(3),
                  ),
                ),
              ),
              const SizedBox(height: 22),
              Row(
                children: [
                  const GradientIconBadge(
                    icon: Icons.auto_awesome_rounded,
                    gradient: AppColors.secondaryGradient,
                    glowColor: AppColors.secondary,
                    size: 46,
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Scan Complete",
                          style: GoogleFonts.playfairDisplay(
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                            color: AppColors.textPrimary,
                          ),
                        ),
                        Text(
                          "4 ingredients detected",
                          style: GoogleFonts.outfit(
                            fontSize: 13,
                            color: AppColors.textSecondary,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 22),
              _scannedRow("🍅", "Tomato", 0.98),
              _scannedRow("🌿", "Basil Leaf", 0.95),
              _scannedRow("🫒", "Olive Oil", 0.92),
              _scannedRow("🧄", "Fresh Garlic", 0.85),
              const SizedBox(height: 22),
              GradientButton(
                label: "Add to Virtual Pot",
                icon: Icons.add_rounded,
                onPressed: () {
                  Navigator.pop(context);
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Row(
                        children: [
                          const Icon(Icons.check_circle, color: Colors.white),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Text(
                              "Added to Virtual Pot! Ready to cook.",
                              style:
                                  GoogleFonts.outfit(fontWeight: FontWeight.bold),
                            ),
                          ),
                        ],
                      ),
                      backgroundColor: AppColors.secondary,
                      behavior: SnackBarBehavior.floating,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                      margin:
                          const EdgeInsets.only(bottom: 90, left: 16, right: 16),
                    ),
                  );
                },
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _scannedRow(String emoji, String name, double confidence) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12.0),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        decoration: BoxDecoration(
          gradient: AppColors.cardSheen,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: AppColors.border, width: 1.3),
          boxShadow: AppColors.softShadow,
        ),
        child: Row(
          children: [
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: AppColors.background,
                shape: BoxShape.circle,
                border: Border.all(color: AppColors.border),
              ),
              alignment: Alignment.center,
              child: Text(emoji, style: const TextStyle(fontSize: 20)),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    name,
                    style: GoogleFonts.outfit(
                      fontSize: 15.5,
                      fontWeight: FontWeight.bold,
                      color: AppColors.textPrimary,
                    ),
                  ),
                  const SizedBox(height: 6),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(3),
                    child: LinearProgressIndicator(
                      value: confidence,
                      minHeight: 5,
                      backgroundColor: AppColors.border,
                      valueColor: const AlwaysStoppedAnimation<Color>(
                          AppColors.secondary),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 12),
            Text(
              "${(confidence * 100).round()}%",
              style: GoogleFonts.spaceGrotesk(
                fontSize: 14,
                fontWeight: FontWeight.bold,
                color: AppColors.secondary,
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.espressoDeep,
      body: Stack(
        children: [
          const Positioned.fill(
            child: DecoratedBox(
              decoration:
                  BoxDecoration(gradient: AppColors.espressoBackground),
            ),
          ),
          Positioned.fill(
            child: AnimatedBuilder(
              animation: _sweepController,
              builder: (context, child) {
                return CustomPaint(
                  painter: CameraViewfinderPainter(
                    isScanning: _isScanning,
                    sweepValue: _sweepController.value,
                  ),
                );
              },
            ),
          ),
          _buildSimulatedIngredients(),
          _buildTelemetryOverlay(),
          _buildBottomDock(),
        ],
      ),
    );
  }

  Widget _buildSimulatedIngredients() {
    return Positioned.fill(
      child: Opacity(
        opacity: 0.16,
        child: Stack(
          children: [
            Positioned(left: 80, top: 250, child: _foodSilhouette("🍅", 70)),
            Positioned(right: 90, top: 300, child: _foodSilhouette("🌿", 60)),
            Positioned(left: 140, top: 420, child: _foodSilhouette("🧄", 65)),
          ],
        ),
      ),
    );
  }

  Widget _foodSilhouette(String emoji, double size) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(color: Colors.white.withOpacity(0.25), width: 1.5),
        color: Colors.white.withOpacity(0.05),
      ),
      child: Center(
        child: Text(emoji, style: TextStyle(fontSize: size * 0.5)),
      ),
    );
  }

  Widget _buildTelemetryOverlay() {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Title
            Text(
              "Pantry Scanner",
              style: GoogleFonts.playfairDisplay(
                color: Colors.white,
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            Text(
              "Point at your ingredients to detect them",
              style: GoogleFonts.outfit(
                color: Colors.white.withOpacity(0.6),
                fontSize: 13,
              ),
            ),
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                GestureDetector(
                  onTap: () => setState(
                      () => _zoomLevel = _zoomLevel == 2.0 ? 1.0 : 2.0),
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 14, vertical: 9),
                    decoration: BoxDecoration(
                      color: Colors.black.withOpacity(0.45),
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(
                          color: Colors.white.withOpacity(0.18), width: 1.0),
                    ),
                    child: Row(
                      children: [
                        const Icon(Icons.zoom_in, color: Colors.white, size: 16),
                        const SizedBox(width: 6),
                        Text(
                          "Macro ${_zoomLevel}x",
                          style: GoogleFonts.spaceGrotesk(
                            color: Colors.white,
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                  decoration: BoxDecoration(
                    color: AppColors.secondary.withOpacity(0.18),
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(color: AppColors.secondary, width: 1.0),
                  ),
                  child: Row(
                    children: [
                      Container(
                        width: 7,
                        height: 7,
                        decoration: const BoxDecoration(
                          color: AppColors.secondaryLight,
                          shape: BoxShape.circle,
                        ),
                      ),
                      const SizedBox(width: 6),
                      Text(
                        "FOCAL LOCK",
                        style: GoogleFonts.spaceGrotesk(
                          color: AppColors.secondaryLight,
                          fontSize: 10,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const Spacer(),
            Row(
              children: [
                _telemetryPill("AE-L", "Auto Exposure"),
                const SizedBox(width: 8),
                _telemetryPill("FPS", "60"),
              ],
            ),
            const SizedBox(height: 130),
          ],
        ),
      ),
    );
  }

  Widget _telemetryPill(String code, String name) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 7),
      decoration: BoxDecoration(
        color: Colors.black.withOpacity(0.4),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            code,
            style: GoogleFonts.spaceGrotesk(
              color: AppColors.primaryLight,
              fontSize: 11,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(width: 6),
          Text(
            name,
            style: GoogleFonts.outfit(
              color: Colors.white.withOpacity(0.6),
              fontSize: 11,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBottomDock() {
    return Align(
      alignment: Alignment.bottomCenter,
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 16.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              GradientButton(
                label: _isScanning ? "Scanning Pantry..." : "Start Scanner",
                icon: _isScanning ? null : Icons.center_focus_strong_rounded,
                onPressed: _isScanning ? null : _startScanning,
              ),
              const SizedBox(height: 100),
            ],
          ),
        ),
      ),
    );
  }
}

class CameraViewfinderPainter extends CustomPainter {
  final bool isScanning;
  final double sweepValue;

  CameraViewfinderPainter({
    required this.isScanning,
    required this.sweepValue,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final width = size.width;
    final height = size.height;

    final framePaint = Paint()
      ..color = Colors.white.withOpacity(0.22)
      ..strokeWidth = 2.5
      ..strokeCap = StrokeCap.round
      ..style = PaintingStyle.stroke;

    const double margin = 40.0;
    const double bracketLen = 24.0;

    canvas.drawPath(
      Path()
        ..moveTo(margin, margin + bracketLen)
        ..lineTo(margin, margin)
        ..lineTo(margin + bracketLen, margin),
      framePaint,
    );
    canvas.drawPath(
      Path()
        ..moveTo(width - margin, margin + bracketLen)
        ..lineTo(width - margin, margin)
        ..lineTo(width - bracketLen - margin, margin),
      framePaint,
    );
    canvas.drawPath(
      Path()
        ..moveTo(margin, height - margin - bracketLen)
        ..lineTo(margin, height - margin)
        ..lineTo(margin + bracketLen, height - margin),
      framePaint,
    );
    canvas.drawPath(
      Path()
        ..moveTo(width - margin, height - margin - bracketLen)
        ..lineTo(width - margin, height - margin)
        ..lineTo(width - bracketLen - margin, height - margin),
      framePaint,
    );

    final hudPaint = Paint()
      ..color = isScanning
          ? AppColors.secondaryLight.withOpacity(0.8)
          : Colors.white.withOpacity(0.28)
      ..strokeWidth = 1.5
      ..style = PaintingStyle.stroke;

    final targetRect = Rect.fromCenter(
      center: center.translate(0, -50),
      width: width * 0.72,
      height: height * 0.36,
    );

    _drawDashedEllipse(canvas, targetRect, hudPaint, 45);

    if (isScanning) {
      final double laserMinY = targetRect.top;
      final double laserMaxY = targetRect.bottom;
      final double laserY = laserMinY + (laserMaxY - laserMinY) * sweepValue;

      final laserGlow = Paint()
        ..color = AppColors.secondary.withOpacity(0.3)
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 14.0);
      canvas.drawRect(
        Rect.fromLTRB(targetRect.left, laserY - 14, targetRect.right, laserY + 14),
        laserGlow,
      );

      final laserLine = Paint()
        ..color = AppColors.secondaryLight
        ..strokeWidth = 2.5
        ..strokeCap = StrokeCap.round;
      canvas.drawLine(
        Offset(targetRect.left - 6, laserY),
        Offset(targetRect.right + 6, laserY),
        laserLine,
      );
    }
  }

  void _drawDashedEllipse(Canvas canvas, Rect rect, Paint paint, int dashCount) {
    final double rx = rect.width / 2;
    final double ry = rect.height / 2;
    final Offset center = rect.center;

    for (int i = 0; i < dashCount; i += 2) {
      final double t1 = (i * 2 * math.pi) / dashCount;
      final double t2 = ((i + 1) * 2 * math.pi) / dashCount;
      final double x1 = center.dx + rx * math.cos(t1);
      final double y1 = center.dy + ry * math.sin(t1);
      final double x2 = center.dx + rx * math.cos(t2);
      final double y2 = center.dy + ry * math.sin(t2);
      canvas.drawLine(Offset(x1, y1), Offset(x2, y2), paint);
    }
  }

  @override
  bool shouldRepaint(covariant CameraViewfinderPainter oldDelegate) {
    return oldDelegate.isScanning != isScanning ||
        oldDelegate.sweepValue != sweepValue;
  }
}
