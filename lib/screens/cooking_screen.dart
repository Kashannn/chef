import 'dart:async';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme/colors.dart';
import '../widgets/botanical_background.dart';
import '../widgets/custom_painters.dart';
import '../widgets/ui_components.dart';

class CookingScreen extends StatefulWidget {
  final String recipeTitle;
  final List<String> steps;

  const CookingScreen({
    super.key,
    required this.recipeTitle,
    required this.steps,
  });

  @override
  State<CookingScreen> createState() => _CookingScreenState();
}

class _CookingScreenState extends State<CookingScreen> {
  int _currentStep = 0;
  bool _isPlaying = false;
  Timer? _timer;

  int _secondsRemaining = 920;

  double _prepProgress = 0.85;
  double _cookProgress = 0.65;
  double _restProgress = 1.0;

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  void _togglePlayPause() {
    if (_isPlaying) {
      _timer?.cancel();
    } else {
      _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
        if (_secondsRemaining > 0) {
          setState(() {
            _secondsRemaining--;
            _prepProgress = (_prepProgress - 0.0005).clamp(0.0, 1.0);
            _cookProgress = (_cookProgress - 0.0003).clamp(0.0, 1.0);
            if (_secondsRemaining < 300) {
              _restProgress = (_secondsRemaining / 300.0).clamp(0.0, 1.0);
            }
          });
        } else {
          _timer?.cancel();
          setState(() => _isPlaying = false);
        }
      });
    }
    setState(() => _isPlaying = !_isPlaying);
  }

  void _nextStep() {
    if (_currentStep < widget.steps.length - 1) {
      setState(() => _currentStep++);
    } else {
      _showSuccessDialog();
    }
  }

  void _prevStep() {
    if (_currentStep > 0) setState(() => _currentStep--);
  }

  void _showSuccessDialog() {
    _timer?.cancel();
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => Dialog(
        backgroundColor: Colors.transparent,
        insetPadding: const EdgeInsets.symmetric(horizontal: 32),
        child: Container(
          padding: const EdgeInsets.all(28),
          decoration: BoxDecoration(
            gradient: AppColors.cardSheen,
            borderRadius: BorderRadius.circular(28),
            border: Border.all(color: AppColors.border, width: 1.4),
            boxShadow: AppColors.liftedShadow,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 80,
                height: 80,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: AppColors.goldGradient,
                  boxShadow: AppColors.glow(AppColors.medinaGold, opacity: 0.4),
                ),
                child: const Icon(Icons.emoji_events_rounded,
                    color: Colors.white, size: 42),
              ),
              const SizedBox(height: 20),
              Text(
                "Chef, you did it! 🎉",
                textAlign: TextAlign.center,
                style: GoogleFonts.playfairDisplay(
                  fontWeight: FontWeight.bold,
                  color: AppColors.textPrimary,
                  fontSize: 24,
                ),
              ),
              const SizedBox(height: 10),
              Text(
                "Your '${widget.recipeTitle}' is ready to be plated. Your streak continues!",
                textAlign: TextAlign.center,
                style: GoogleFonts.outfit(
                  color: AppColors.textSecondary,
                  fontSize: 14.5,
                  height: 1.45,
                ),
              ),
              const SizedBox(height: 24),
              GradientButton(
                label: "Return to Dashboard",
                icon: Icons.home_rounded,
                onPressed: () {
                  Navigator.pop(context);
                  Navigator.pop(context);
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  String _formatTimerString(int totalSeconds) {
    final minutes = totalSeconds ~/ 60;
    final seconds = totalSeconds % 60;
    return "${minutes.toString().padLeft(2, '0')}:${seconds.toString().padLeft(2, '0')}";
  }

  @override
  Widget build(BuildContext context) {
    final progressPct = (_currentStep + 1) / widget.steps.length;

    return Scaffold(
      body: BotanicalBackground(
        child: SafeArea(
          child: Column(
            children: [
              // Header
              Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
                child: Row(
                  children: [
                    GestureDetector(
                      onTap: () => Navigator.pop(context),
                      child: Container(
                        width: 44,
                        height: 44,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          shape: BoxShape.circle,
                          border:
                              Border.all(color: AppColors.border, width: 1.3),
                          boxShadow: AppColors.softShadow,
                        ),
                        child: const Icon(Icons.arrow_back_ios_new_rounded,
                            color: AppColors.textPrimary, size: 18),
                      ),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            widget.recipeTitle.toUpperCase(),
                            overflow: TextOverflow.ellipsis,
                            style: GoogleFonts.spaceGrotesk(
                              color: AppColors.primary,
                              fontSize: 12,
                              fontWeight: FontWeight.bold,
                              letterSpacing: 1.4,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            "Step ${_currentStep + 1} of ${widget.steps.length}",
                            style: GoogleFonts.outfit(
                              color: AppColors.textSecondary,
                              fontSize: 14,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),

              // Progress
              Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 24.0, vertical: 6.0),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(4),
                  child: Stack(
                    children: [
                      Container(height: 7, color: AppColors.border),
                      AnimatedFractionallySizedBox(
                        duration: const Duration(milliseconds: 350),
                        curve: Curves.easeOutCubic,
                        widthFactor: progressPct,
                        child: Container(
                          height: 7,
                          decoration: const BoxDecoration(
                              gradient: AppColors.primaryGradient),
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 18),

              // Instruction card
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24.0),
                  child: SingleChildScrollView(
                    physics: const BouncingScrollPhysics(),
                    child: Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(26.0),
                      decoration: BoxDecoration(
                        gradient: AppColors.cardSheen,
                        borderRadius: BorderRadius.circular(26),
                        border: Border.all(color: AppColors.border, width: 1.4),
                        boxShadow: AppColors.softShadow,
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Container(
                                width: 46,
                                height: 46,
                                decoration: BoxDecoration(
                                  gradient: AppColors.primaryGradient,
                                  borderRadius: BorderRadius.circular(14),
                                  boxShadow: AppColors.glow(AppColors.primary,
                                      opacity: 0.25),
                                ),
                                alignment: Alignment.center,
                                child: Text(
                                  "${_currentStep + 1}",
                                  style: GoogleFonts.spaceGrotesk(
                                    color: Colors.white,
                                    fontWeight: FontWeight.bold,
                                    fontSize: 20,
                                  ),
                                ),
                              ),
                              const SizedBox(width: 12),
                              Text(
                                "Current Step",
                                style: GoogleFonts.outfit(
                                  color: AppColors.textSecondary,
                                  fontSize: 13,
                                  fontWeight: FontWeight.w600,
                                  letterSpacing: 0.4,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 18),
                          Text(
                            widget.steps[_currentStep],
                            style: GoogleFonts.playfairDisplay(
                              fontSize: 22,
                              fontWeight: FontWeight.bold,
                              height: 1.5,
                              color: AppColors.textPrimary,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),

              // Timer gauge
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 20.0),
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    CustomPaint(
                      size: const Size(184, 184),
                      painter: SegmentTimerGaugePainter(
                        prepProgress: _prepProgress,
                        cookProgress: _cookProgress,
                        restProgress: _restProgress,
                      ),
                    ),
                    Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          _formatTimerString(_secondsRemaining),
                          style: GoogleFonts.spaceGrotesk(
                            fontSize: 34,
                            fontWeight: FontWeight.bold,
                            color: AppColors.textPrimary,
                          ),
                        ),
                        Text(
                          "REMAINING",
                          style: GoogleFonts.outfit(
                            fontSize: 10,
                            letterSpacing: 1.4,
                            fontWeight: FontWeight.w600,
                            color: AppColors.textSecondary,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              // Legend
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  _buildLegendItem("Prep", const Color(0xFF10B981)),
                  const SizedBox(width: 20),
                  _buildLegendItem("Cook", AppColors.secondary),
                  const SizedBox(width: 20),
                  _buildLegendItem("Rest", AppColors.primary),
                ],
              ),

              const SizedBox(height: 22),

              // Controls
              Padding(
                padding:
                    const EdgeInsets.only(left: 24, right: 24, bottom: 28),
                child: Row(
                  children: [
                    _circleControl(
                      Icons.skip_previous_rounded,
                      AppColors.textPrimary,
                      _prevStep,
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: GradientButton(
                        label: _isPlaying ? "Pause Timer" : "Start Timer",
                        icon: _isPlaying
                            ? Icons.pause_rounded
                            : Icons.play_arrow_rounded,
                        onPressed: _togglePlayPause,
                      ),
                    ),
                    const SizedBox(width: 14),
                    _circleControl(
                      _currentStep == widget.steps.length - 1
                          ? Icons.done_all_rounded
                          : Icons.skip_next_rounded,
                      AppColors.primary,
                      _nextStep,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _circleControl(IconData icon, Color iconColor, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 58,
        width: 58,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: Colors.white,
          border: Border.all(color: AppColors.border, width: 1.4),
          boxShadow: AppColors.softShadow,
        ),
        child: Icon(icon, color: iconColor, size: 24),
      ),
    );
  }

  Widget _buildLegendItem(String label, Color color) {
    return Row(
      children: [
        Container(
          width: 9,
          height: 9,
          decoration: BoxDecoration(shape: BoxShape.circle, color: color),
        ),
        const SizedBox(width: 6),
        Text(
          label,
          style: GoogleFonts.outfit(
            fontSize: 12,
            fontWeight: FontWeight.w600,
            color: AppColors.textSecondary,
          ),
        ),
      ],
    );
  }
}
