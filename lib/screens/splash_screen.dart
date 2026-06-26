import 'dart:async';
import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme/colors.dart';
import 'onboarding_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with TickerProviderStateMixin {
  late AnimationController _controller; // entrance
  late AnimationController _pulseController; // halo pulse
  late AnimationController _cookController; // stirring + steam loop
  late Animation<double> _scaleAnimation;
  late Animation<double> _dropAnimation;
  late Animation<double> _fadeTextAnimation;
  Timer? _navTimer;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1600),
    );
    _pulseController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2200),
    )..repeat(reverse: true);
    _cookController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2200),
    )..repeat();

    _scaleAnimation = Tween<double>(begin: 0.4, end: 1.0).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.0, 0.6, curve: Curves.elasticOut),
      ),
    );

    // Chef "drops in" from above
    _dropAnimation = Tween<double>(begin: -60.0, end: 0.0).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.0, 0.55, curve: Curves.easeOutBack),
      ),
    );

    _fadeTextAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.5, 1.0, curve: Curves.easeIn),
      ),
    );

    _controller.forward();

    _navTimer = Timer(const Duration(milliseconds: 13400), () {
      if (mounted) {
        Navigator.of(context).pushReplacement(
          PageRouteBuilder(
            pageBuilder: (context, animation, secondaryAnimation) =>
                const OnboardingScreen(),
            transitionsBuilder:
                (context, animation, secondaryAnimation, child) {
              return FadeTransition(opacity: animation, child: child);
            },
            transitionDuration: const Duration(milliseconds: 800),
          ),
        );
      }
    });
  }

  @override
  void dispose() {
    _navTimer?.cancel();
    _controller.dispose();
    _pulseController.dispose();
    _cookController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(gradient: AppColors.warmBackground),
        child: Stack(
          children: [
            Positioned(
              top: -100,
              right: -90,
              child: _blob(AppColors.primary.withOpacity(0.14), 280),
            ),
            Positioned(
              bottom: -110,
              left: -90,
              child: _blob(AppColors.secondary.withOpacity(0.10), 300),
            ),
            Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // Animated chef cooking scene
                  AnimatedBuilder(
                    animation: Listenable.merge(
                        [_controller, _pulseController, _cookController]),
                    builder: (context, child) {
                      final pulse = 0.92 + (_pulseController.value * 0.12);
                      return Transform.translate(
                        offset: Offset(0, _dropAnimation.value),
                        child: Transform.scale(
                          scale: _scaleAnimation.value,
                          child: Stack(
                            alignment: Alignment.center,
                            children: [
                              Transform.scale(
                                scale: pulse,
                                child: Container(
                                  width: 230,
                                  height: 230,
                                  decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    gradient: RadialGradient(colors: [
                                      AppColors.primary.withOpacity(0.16),
                                      AppColors.primary.withOpacity(0),
                                    ]),
                                  ),
                                ),
                              ),
                              Container(
                                width: 190,
                                height: 190,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  gradient: const LinearGradient(
                                    begin: Alignment.topLeft,
                                    end: Alignment.bottomRight,
                                    colors: [
                                      Colors.white,
                                      Color(0xFFFFF3EC),
                                    ],
                                  ),
                                  boxShadow: AppColors.glow(AppColors.primary,
                                      opacity: 0.22),
                                  border: Border.all(
                                    color: AppColors.primary.withOpacity(0.08),
                                    width: 1.5,
                                  ),
                                ),
                                child: CustomPaint(
                                  painter: ChefCookingPainter(
                                    t: _cookController.value,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                  const SizedBox(height: 42),

                  // Brand
                  AnimatedBuilder(
                    animation: _controller,
                    builder: (context, child) {
                      return Opacity(
                        opacity: _fadeTextAnimation.value,
                        child: Transform.translate(
                          offset:
                              Offset(0, (1 - _fadeTextAnimation.value) * 16),
                          child: child,
                        ),
                      );
                    },
                    child: Column(
                      children: [
                        RichText(
                          text: TextSpan(
                            style: GoogleFonts.playfairDisplay(
                              fontSize: 38,
                              fontWeight: FontWeight.bold,
                              color: AppColors.textPrimary,
                            ),
                            children: const [
                              TextSpan(text: 'Chef'),
                              TextSpan(
                                text: 'Companion',
                                style: TextStyle(color: AppColors.primary),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 12),
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 16, vertical: 8),
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.7),
                            borderRadius: BorderRadius.circular(20),
                            border:
                                Border.all(color: AppColors.border, width: 1),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              const Text("👨‍🍳",
                                  style: TextStyle(fontSize: 14)),
                              const SizedBox(width: 7),
                              Text(
                                "Let's get cooking",
                                style: GoogleFonts.outfit(
                                  fontSize: 14,
                                  color: AppColors.textSecondary,
                                  letterSpacing: 0.5,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            // Loading dots
            Positioned(
              bottom: 56,
              left: 0,
              right: 0,
              child: AnimatedBuilder(
                animation: Listenable.merge([_fadeTextAnimation, _cookController]),
                builder: (context, _) => Opacity(
                  opacity: _fadeTextAnimation.value,
                  child: _LoadingDots(t: _cookController.value),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _blob(Color color, double size) => Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          gradient: RadialGradient(colors: [color, color.withOpacity(0)]),
        ),
      );
}

// Three bouncing loading dots
class _LoadingDots extends StatelessWidget {
  final double t;
  const _LoadingDots({required this.t});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(3, (i) {
        final phase = (t + i * 0.18) % 1.0;
        final lift = math.sin(phase * 2 * math.pi).clamp(0.0, 1.0);
        return Container(
          margin: const EdgeInsets.symmetric(horizontal: 4),
          width: 8,
          height: 8,
          transform: Matrix4.translationValues(0, -lift * 6, 0),
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: AppColors.primary.withOpacity(0.4 + lift * 0.6),
          ),
        );
      }),
    );
  }
}

// =====================================================================
// Hand-painted CHEF cooking scene: chef stirring a steaming pot
// =====================================================================
class ChefCookingPainter extends CustomPainter {
  final double t; // 0..1 looping

  ChefCookingPainter({required this.t});

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final cx = w / 2;

    final skin = const Color(0xFFF1C7A0);
    final coat = Colors.white;
    final outline = AppColors.textPrimary;

    // Geometry
    final headR = w * 0.135;
    final headC = Offset(cx, w * 0.40);
    final potRimY = w * 0.70;
    final potTopHalf = w * 0.30;
    final potH = w * 0.20;

    final stir = math.sin(t * 2 * math.pi); // -1..1
    final stir2 = math.cos(t * 2 * math.pi);

    // ---------- STEAM (behind everything) ----------
    _drawSteam(canvas, Offset(cx - potTopHalf * 0.45, potRimY - 4), w, t, 0);
    _drawSteam(canvas, Offset(cx, potRimY - 8), w, t, 1.1);
    _drawSteam(canvas, Offset(cx + potTopHalf * 0.45, potRimY - 4), w, t, 2.2);

    // ---------- CHEF COAT (shoulders/body) ----------
    final coatPaint = Paint()
      ..color = coat
      ..style = PaintingStyle.fill;
    final coatOutline = Paint()
      ..color = outline
      ..style = PaintingStyle.stroke
      ..strokeWidth = w * 0.016;

    final coatPath = Path()
      ..moveTo(cx - headR * 1.7, potRimY - headR * 0.2)
      ..quadraticBezierTo(
          cx - headR * 1.5, headC.dy + headR * 0.4, cx - headR * 0.7, headC.dy + headR * 0.9)
      ..quadraticBezierTo(cx, headC.dy + headR * 1.3, cx + headR * 0.7, headC.dy + headR * 0.9)
      ..quadraticBezierTo(
          cx + headR * 1.5, headC.dy + headR * 0.4, cx + headR * 1.7, potRimY - headR * 0.2)
      ..close();
    canvas.drawPath(coatPath, coatPaint);
    canvas.drawPath(coatPath, coatOutline);

    // Coat collar V
    final collar = Paint()
      ..color = AppColors.primary
      ..style = PaintingStyle.fill;
    final collarPath = Path()
      ..moveTo(cx - headR * 0.55, headC.dy + headR * 0.85)
      ..lineTo(cx, headC.dy + headR * 1.5)
      ..lineTo(cx + headR * 0.55, headC.dy + headR * 0.85)
      ..close();
    canvas.drawPath(collarPath, collar);

    // ---------- LEFT ARM (resting on pot rim) ----------
    final armPaint = Paint()
      ..color = coat
      ..style = PaintingStyle.stroke
      ..strokeWidth = w * 0.075
      ..strokeCap = StrokeCap.round;
    final armOutline = Paint()
      ..color = outline
      ..style = PaintingStyle.stroke
      ..strokeWidth = w * 0.095
      ..strokeCap = StrokeCap.round;

    final lShoulder = Offset(cx - headR * 1.4, headC.dy + headR * 1.1);
    final lHand = Offset(cx - potTopHalf * 0.7, potRimY - potH * 0.1);
    canvas.drawLine(lShoulder, lHand, armOutline);
    canvas.drawLine(lShoulder, lHand, armPaint);
    // left hand
    canvas.drawCircle(lHand, w * 0.038, Paint()..color = skin);
    canvas.drawCircle(
        lHand, w * 0.038, Paint()..color = outline..style = PaintingStyle.stroke..strokeWidth = w * 0.012);

    // ---------- RIGHT ARM + STIRRING SPOON ----------
    final rShoulder = Offset(cx + headR * 1.4, headC.dy + headR * 1.1);
    // grip sways left-right for stirring
    final grip = Offset(cx + potTopHalf * 0.18 + stir * w * 0.07,
        potRimY - potH * 0.5 + stir2 * w * 0.02);

    canvas.drawLine(rShoulder, grip, armOutline);
    canvas.drawLine(rShoulder, grip, armPaint);

    // Spoon (wooden) from grip down into pot
    final spoonTip = Offset(cx + stir * w * 0.12, potRimY + potH * 0.35);
    final spoonPaint = Paint()
      ..color = const Color(0xFF9C6B3F)
      ..style = PaintingStyle.stroke
      ..strokeWidth = w * 0.03
      ..strokeCap = StrokeCap.round;
    canvas.drawLine(grip, spoonTip, spoonPaint);
    // spoon bowl
    canvas.drawCircle(spoonTip, w * 0.035, Paint()..color = const Color(0xFFB07C48));

    // right hand on grip
    canvas.drawCircle(grip, w * 0.04, Paint()..color = skin);
    canvas.drawCircle(grip, w * 0.04,
        Paint()..color = outline..style = PaintingStyle.stroke..strokeWidth = w * 0.012);

    // ---------- HEAD ----------
    canvas.drawCircle(headC, headR, Paint()..color = skin);
    canvas.drawCircle(headC, headR,
        Paint()..color = outline..style = PaintingStyle.stroke..strokeWidth = w * 0.016);

    // cheeks
    final cheek = Paint()..color = AppColors.primary.withOpacity(0.22);
    canvas.drawCircle(Offset(headC.dx - headR * 0.55, headC.dy + headR * 0.25), headR * 0.2, cheek);
    canvas.drawCircle(Offset(headC.dx + headR * 0.55, headC.dy + headR * 0.25), headR * 0.2, cheek);

    // eyes (happy)
    final eyePaint = Paint()
      ..color = outline
      ..style = PaintingStyle.stroke
      ..strokeWidth = w * 0.018
      ..strokeCap = StrokeCap.round;
    _arc(canvas, Offset(headC.dx - headR * 0.4, headC.dy - headR * 0.05), headR * 0.22, eyePaint);
    _arc(canvas, Offset(headC.dx + headR * 0.4, headC.dy - headR * 0.05), headR * 0.22, eyePaint);

    // smile
    final smile = Path();
    smile.moveTo(headC.dx - headR * 0.35, headC.dy + headR * 0.4);
    smile.quadraticBezierTo(
        headC.dx, headC.dy + headR * 0.75, headC.dx + headR * 0.35, headC.dy + headR * 0.4);
    canvas.drawPath(smile, eyePaint);

    // ---------- CHEF HAT (toque) ----------
    _drawChefHat(canvas, headC, headR, t);

    // ---------- POT (front, covers coat bottom + spoon tip) ----------
    _drawPot(canvas, cx, potRimY, potTopHalf, potH, outline, w);
  }

  void _arc(Canvas canvas, Offset c, double r, Paint p) {
    // small downward-curved happy eye
    canvas.drawArc(
        Rect.fromCircle(center: c, radius: r), math.pi, math.pi, false, p);
  }

  void _drawChefHat(Canvas canvas, Offset headC, double headR, double t) {
    final w = headR / 0.135;
    final hatBottom = headC.dy - headR * 0.55;
    final bandH = headR * 0.42;
    final hatW = headR * 1.7;

    final white = Paint()..color = Colors.white;
    final outline = Paint()
      ..color = AppColors.textPrimary
      ..style = PaintingStyle.stroke
      ..strokeWidth = w * 0.016;

    // Band
    final bandRect = RRect.fromRectAndRadius(
      Rect.fromCenter(
          center: Offset(headC.dx, hatBottom - bandH / 2),
          width: hatW,
          height: bandH),
      Radius.circular(bandH * 0.45),
    );
    canvas.drawRRect(bandRect, white);
    canvas.drawRRect(bandRect, outline);

    // Puffy top (three overlapping circles) with gentle bob
    final bob = math.sin(t * 2 * math.pi) * headR * 0.04;
    final puffY = hatBottom - bandH - headR * 0.45 + bob;
    final pr = headR * 0.55;
    final puffPath = Path()
      ..addOval(Rect.fromCircle(
          center: Offset(headC.dx - hatW * 0.28, puffY + headR * 0.12),
          radius: pr * 0.85))
      ..addOval(Rect.fromCircle(
          center: Offset(headC.dx + hatW * 0.28, puffY + headR * 0.12),
          radius: pr * 0.85))
      ..addOval(
          Rect.fromCircle(center: Offset(headC.dx, puffY), radius: pr));
    canvas.drawPath(puffPath, white);
    canvas.drawPath(puffPath, outline);
  }

  void _drawPot(Canvas canvas, double cx, double rimY, double topHalf,
      double potH, Color outline, double w) {
    final potBody = Paint()
      ..shader = const LinearGradient(
        colors: [Color(0xFFF47B52), Color(0xFFCE4A2E)],
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
      ).createShader(
          Rect.fromLTWH(cx - topHalf, rimY, topHalf * 2, potH * 1.3));
    final potOutline = Paint()
      ..color = outline
      ..style = PaintingStyle.stroke
      ..strokeWidth = w * 0.018;

    // Body (slightly tapered)
    final bottomHalf = topHalf * 0.82;
    final potPath = Path()
      ..moveTo(cx - topHalf, rimY + potH * 0.1)
      ..lineTo(cx - bottomHalf, rimY + potH)
      ..quadraticBezierTo(cx, rimY + potH * 1.18, cx + bottomHalf, rimY + potH)
      ..lineTo(cx + topHalf, rimY + potH * 0.1)
      ..close();
    canvas.drawPath(potPath, potBody);
    canvas.drawPath(potPath, potOutline);

    // Rim
    final rim = RRect.fromRectAndRadius(
      Rect.fromCenter(
          center: Offset(cx, rimY + potH * 0.05),
          width: topHalf * 2 + w * 0.05,
          height: potH * 0.28),
      Radius.circular(potH * 0.14),
    );
    canvas.drawRRect(rim, Paint()..color = const Color(0xFFE05C3E));
    canvas.drawRRect(rim, potOutline);

    // Handles
    final handle = Paint()
      ..color = outline
      ..style = PaintingStyle.stroke
      ..strokeWidth = w * 0.03
      ..strokeCap = StrokeCap.round;
    canvas.drawLine(Offset(cx - topHalf - w * 0.01, rimY + potH * 0.18),
        Offset(cx - topHalf - w * 0.09, rimY + potH * 0.18), handle);
    canvas.drawLine(Offset(cx + topHalf + w * 0.01, rimY + potH * 0.18),
        Offset(cx + topHalf + w * 0.09, rimY + potH * 0.18), handle);
  }

  void _drawSteam(
      Canvas canvas, Offset base, double w, double t, double phase) {
    final paint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = w * 0.022
      ..strokeCap = StrokeCap.round;

    final riseT = (t + phase * 0.3) % 1.0;
    final opacity = (math.sin(riseT * math.pi)).clamp(0.0, 1.0) * 0.5;
    paint.color = AppColors.secondary.withOpacity(opacity * 0.7 + 0.05);

    final h = w * 0.34;
    final amp = w * 0.05;
    final ph = t * 2 * math.pi + phase;

    final path = Path();
    path.moveTo(base.dx, base.dy - riseT * w * 0.05);
    path.cubicTo(
      base.dx + amp * math.sin(ph),
      base.dy - h * 0.33,
      base.dx - amp * math.cos(ph),
      base.dy - h * 0.66,
      base.dx + amp * 0.5 * math.sin(ph),
      base.dy - h,
    );
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant ChefCookingPainter oldDelegate) =>
      oldDelegate.t != t;
}
