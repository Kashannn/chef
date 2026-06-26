import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme/colors.dart';
import '../widgets/botanical_background.dart';
import '../widgets/ui_components.dart';
import 'main_navigation.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _pageController = PageController();
  int _currentStep = 0;
  final int _totalSteps = 5;

  final List<String> _diets = [
    '🥦 Vegan',
    '🥑 Keto',
    '🌾 Gluten-Free',
    '🥩 High-Protein'
  ];
  final Set<int> _selectedDiets = {};

  final List<String> _equipment = [
    'Oven',
    'Microwave',
    'Blender',
    'Air Fryer',
    'Slow Cooker'
  ];
  final Set<int> _selectedEquipment = {};

  int _selectedSkillIndex = 1;
  final List<Map<String, String>> _skillLevels = [
    {
      'title': 'Beginner',
      'desc':
          'I want simple instructions and basic ingredients. Just starting my culinary journey.',
      'badge': '🍳'
    },
    {
      'title': 'Intermediate',
      'desc':
          'I know basic techniques and enjoy exploring new flavor pairings and recipes.',
      'badge': '🧑‍🍳'
    },
    {
      'title': 'Professional',
      'desc':
          'I love advanced techniques, precise timing, and gourmet presentations.',
      'badge': '⭐'
    },
  ];

  final TextEditingController _nameController =
      TextEditingController(text: 'Julian');

  @override
  void dispose() {
    _pageController.dispose();
    _nameController.dispose();
    super.dispose();
  }

  void _nextPage() {
    if (_currentStep < _totalSteps - 1) {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 400),
        curve: Curves.easeInOutCubic,
      );
    } else {
      _finishOnboarding();
    }
  }

  void _prevPage() {
    if (_currentStep > 0) {
      _pageController.previousPage(
        duration: const Duration(milliseconds: 400),
        curve: Curves.easeInOutCubic,
      );
    }
  }

  void _finishOnboarding() {
    Navigator.of(context).pushReplacement(
      PageRouteBuilder(
        pageBuilder: (context, animation, secondaryAnimation) => MainNavigation(
          userName: _nameController.text.trim().isEmpty
              ? 'Julian'
              : _nameController.text.trim(),
        ),
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          return FadeTransition(opacity: animation, child: child);
        },
        transitionDuration: const Duration(milliseconds: 600),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final bool isLast = _currentStep == _totalSteps - 1;
    return Scaffold(
      body: BotanicalBackground(
        child: SafeArea(
          child: Column(
            children: [
              // Top bar: back / progress / skip
              Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    if (_currentStep > 0)
                      _circleButton(
                          Icons.arrow_back_ios_new_rounded, _prevPage)
                    else
                      const SizedBox(width: 44, height: 44),
                    Row(
                      children: List.generate(
                        _totalSteps,
                        (index) => AnimatedContainer(
                          duration: const Duration(milliseconds: 300),
                          width: index == _currentStep ? 26 : 8,
                          height: 8,
                          margin: const EdgeInsets.symmetric(horizontal: 3),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(4),
                            gradient: index == _currentStep
                                ? AppColors.primaryGradient
                                : null,
                            color: index == _currentStep
                                ? null
                                : AppColors.primary.withOpacity(0.18),
                          ),
                        ),
                      ),
                    ),
                    isLast
                        ? const SizedBox(width: 44, height: 44)
                        : TextButton(
                            onPressed: _finishOnboarding,
                            child: Text(
                              "Skip",
                              style: GoogleFonts.outfit(
                                color: AppColors.textSecondary,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                  ],
                ),
              ),

              Expanded(
                child: PageView(
                  controller: _pageController,
                  physics: const NeverScrollableScrollPhysics(),
                  onPageChanged: (page) =>
                      setState(() => _currentStep = page),
                  children: [
                    _buildStepWelcome(),
                    _buildStepDiets(),
                    _buildStepEquipment(),
                    _buildStepSkill(),
                    _buildStepComplete(),
                  ],
                ),
              ),

              Padding(
                padding: const EdgeInsets.fromLTRB(24, 8, 24, 24),
                child: isLast
                    ? GradientButton(
                        label: "Create Chef Profile",
                        icon: Icons.auto_awesome_rounded,
                        gradient: AppColors.goldGradient,
                        glowColor: AppColors.medinaGold,
                        onPressed: _finishOnboarding,
                      )
                    : GradientButton(
                        label: _currentStep == 0 ? "Get Started" : "Continue",
                        icon: Icons.arrow_forward_rounded,
                        onPressed: _nextPage,
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _circleButton(IconData icon, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 44,
        height: 44,
        decoration: BoxDecoration(
          color: Colors.white,
          shape: BoxShape.circle,
          border: Border.all(color: AppColors.border, width: 1.3),
          boxShadow: AppColors.softShadow,
        ),
        child: Icon(icon, color: AppColors.textPrimary, size: 18),
      ),
    );
  }

  // --- STEP 1: WELCOME ---
  Widget _buildStepWelcome() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24.0),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          SizedBox(
            height: 240,
            child: Stack(
              alignment: Alignment.center,
              children: [
                Container(
                  width: 180,
                  height: 180,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: RadialGradient(colors: [
                      AppColors.secondary.withOpacity(0.14),
                      AppColors.secondary.withOpacity(0),
                    ]),
                  ),
                ),
                Positioned(
                  left: 14,
                  top: 24,
                  child: Transform.rotate(
                    angle: -0.15,
                    child: _welcomeIngredientCard('🍅', 'Ripe Tomato', '4 pcs'),
                  ),
                ),
                Positioned(
                  right: 8,
                  top: 38,
                  child: Transform.rotate(
                    angle: 0.12,
                    child: _welcomeIngredientCard('🧄', 'Fresh Garlic', '1 head'),
                  ),
                ),
                Positioned(
                  bottom: 8,
                  child: Transform.rotate(
                    angle: -0.02,
                    child: _welcomeIngredientCard('🍝', 'Durum Pasta', '500g'),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 36),
          Text(
            "Scan Your Pantry",
            textAlign: TextAlign.center,
            style: GoogleFonts.playfairDisplay(
              fontSize: 33,
              fontWeight: FontWeight.bold,
              color: AppColors.textPrimary,
            ),
          ),
          const SizedBox(height: 14),
          Text(
            "No more wasted food. Scan ingredients, track your virtual cupboard, and generate gourmet recipes instantly.",
            textAlign: TextAlign.center,
            style: GoogleFonts.outfit(
              fontSize: 15.5,
              height: 1.55,
              color: AppColors.textSecondary,
            ),
          ),
        ],
      ),
    );
  }

  Widget _welcomeIngredientCard(String emoji, String title, String count) {
    return Container(
      width: 140,
      padding: const EdgeInsets.all(13),
      decoration: BoxDecoration(
        gradient: AppColors.cardSheen,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: AppColors.border, width: 1.2),
        boxShadow: AppColors.softShadow,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 42,
            height: 42,
            decoration: BoxDecoration(
              color: AppColors.background,
              shape: BoxShape.circle,
              border: Border.all(color: AppColors.border),
            ),
            alignment: Alignment.center,
            child: Text(emoji, style: const TextStyle(fontSize: 20)),
          ),
          const SizedBox(height: 12),
          Text(
            title,
            style: GoogleFonts.outfit(
              fontWeight: FontWeight.bold,
              fontSize: 14,
              color: AppColors.textPrimary,
            ),
          ),
          const SizedBox(height: 3),
          Text(
            "Stock: $count",
            style: GoogleFonts.outfit(
              fontSize: 11,
              color: AppColors.textSecondary,
            ),
          ),
        ],
      ),
    );
  }

  // --- STEP 2: DIETARY PREFERENCES ---
  Widget _buildStepDiets() {
    return _stepScaffold(
      title: "Dietary Profile",
      subtitle: "Tailor suggestions to your eating style. You can select multiple.",
      child: Wrap(
        spacing: 12,
        runSpacing: 14,
        children: List.generate(_diets.length, (index) {
          final isSelected = _selectedDiets.contains(index);
          return GestureDetector(
            onTap: () => setState(() {
              isSelected
                  ? _selectedDiets.remove(index)
                  : _selectedDiets.add(index);
            }),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 220),
              padding:
                  const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
              decoration: BoxDecoration(
                gradient: isSelected ? AppColors.secondaryGradient : null,
                color: isSelected ? null : AppColors.cardBg,
                borderRadius: BorderRadius.circular(22),
                border: Border.all(
                  color: isSelected ? AppColors.secondary : AppColors.border,
                  width: 1.5,
                ),
                boxShadow: isSelected
                    ? AppColors.glow(AppColors.secondary, opacity: 0.28)
                    : AppColors.softShadow,
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    _diets[index],
                    style: GoogleFonts.outfit(
                      fontSize: 15.5,
                      fontWeight:
                          isSelected ? FontWeight.bold : FontWeight.w500,
                      color: isSelected ? Colors.white : AppColors.textPrimary,
                    ),
                  ),
                  if (isSelected) ...[
                    const SizedBox(width: 8),
                    const Icon(Icons.check_circle_rounded,
                        color: Colors.white, size: 18),
                  ],
                ],
              ),
            ),
          );
        }),
      ),
    );
  }

  // --- STEP 3: EQUIPMENT CHECKLIST ---
  Widget _buildStepEquipment() {
    return _stepScaffold(
      title: "Kitchen Equipment",
      subtitle: "What appliances are available in your kitchen?",
      expandChild: true,
      child: ListView.builder(
        physics: const BouncingScrollPhysics(),
        padding: const EdgeInsets.only(top: 4),
        itemCount: _equipment.length,
        itemBuilder: (context, index) {
          final isSelected = _selectedEquipment.contains(index);
          return Padding(
            padding: const EdgeInsets.only(bottom: 12.0),
            child: GestureDetector(
              onTap: () => setState(() {
                isSelected
                    ? _selectedEquipment.remove(index)
                    : _selectedEquipment.add(index);
              }),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                padding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                decoration: BoxDecoration(
                  gradient: AppColors.cardSheen,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(
                    color: isSelected ? AppColors.primary : AppColors.border,
                    width: isSelected ? 1.6 : 1.2,
                  ),
                  boxShadow: isSelected
                      ? AppColors.glow(AppColors.primary, opacity: 0.16)
                      : AppColors.softShadow,
                ),
                child: Row(
                  children: [
                    Container(
                      width: 42,
                      height: 42,
                      decoration: BoxDecoration(
                        color: isSelected
                            ? AppColors.primary.withOpacity(0.12)
                            : AppColors.background,
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: Icon(
                        _getEquipmentIcon(_equipment[index]),
                        color: isSelected
                            ? AppColors.primary
                            : AppColors.textSecondary,
                        size: 22,
                      ),
                    ),
                    const SizedBox(width: 14),
                    Text(
                      _equipment[index],
                      style: GoogleFonts.outfit(
                        fontSize: 16,
                        fontWeight:
                            isSelected ? FontWeight.bold : FontWeight.w500,
                        color: AppColors.textPrimary,
                      ),
                    ),
                    const Spacer(),
                    AnimatedContainer(
                      duration: const Duration(milliseconds: 200),
                      width: 26,
                      height: 26,
                      decoration: BoxDecoration(
                        gradient:
                            isSelected ? AppColors.primaryGradient : null,
                        color: isSelected ? null : Colors.transparent,
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(
                          color: isSelected
                              ? AppColors.primary
                              : AppColors.border,
                          width: 1.5,
                        ),
                      ),
                      child: isSelected
                          ? const Icon(Icons.check_rounded,
                              size: 17, color: Colors.white)
                          : null,
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  IconData _getEquipmentIcon(String eqName) {
    switch (eqName) {
      case 'Oven':
        return Icons.kitchen_outlined;
      case 'Microwave':
        return Icons.microwave_outlined;
      case 'Blender':
        return Icons.blender_outlined;
      case 'Air Fryer':
        return Icons.soup_kitchen_outlined;
      case 'Slow Cooker':
        return Icons.cookie_outlined;
      default:
        return Icons.kitchen;
    }
  }

  // --- STEP 4: SKILL LEVEL ---
  Widget _buildStepSkill() {
    return _stepScaffold(
      title: "Culinary Experience",
      subtitle: "How comfortable are you in the kitchen?",
      child: Column(
        children: List.generate(_skillLevels.length, (index) {
          final isSelected = _selectedSkillIndex == index;
          return Padding(
            padding: const EdgeInsets.only(bottom: 14.0),
            child: GestureDetector(
              onTap: () => setState(() => _selectedSkillIndex = index),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 220),
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(
                  gradient: AppColors.cardSheen,
                  borderRadius: BorderRadius.circular(22),
                  border: Border.all(
                    color: isSelected ? AppColors.primary : AppColors.border,
                    width: isSelected ? 2.0 : 1.2,
                  ),
                  boxShadow: isSelected
                      ? AppColors.glow(AppColors.primary, opacity: 0.16)
                      : AppColors.softShadow,
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      width: 54,
                      height: 54,
                      decoration: BoxDecoration(
                        color: AppColors.primary.withOpacity(0.08),
                        borderRadius: BorderRadius.circular(16),
                      ),
                      alignment: Alignment.center,
                      child: Text(
                        _skillLevels[index]['badge']!,
                        style: const TextStyle(fontSize: 28),
                      ),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Text(
                                _skillLevels[index]['title']!,
                                style: GoogleFonts.outfit(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 17,
                                  color: AppColors.textPrimary,
                                ),
                              ),
                              const Spacer(),
                              if (isSelected)
                                const Icon(Icons.check_circle_rounded,
                                    color: AppColors.primary, size: 20),
                            ],
                          ),
                          const SizedBox(height: 5),
                          Text(
                            _skillLevels[index]['desc']!,
                            style: GoogleFonts.outfit(
                              fontSize: 12.5,
                              height: 1.45,
                              color: AppColors.textSecondary,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        }),
      ),
    );
  }

  // --- STEP 5: COMPLETE ---
  Widget _buildStepComplete() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24.0),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 96,
            height: 96,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: AppColors.primaryGradient,
              boxShadow: AppColors.glow(AppColors.primary, opacity: 0.4),
            ),
            child: const Icon(Icons.check_rounded, color: Colors.white, size: 50),
          ),
          const SizedBox(height: 28),
          Text(
            "Chef Profile Ready!",
            style: GoogleFonts.playfairDisplay(
              fontSize: 31,
              fontWeight: FontWeight.bold,
              color: AppColors.textPrimary,
            ),
          ),
          const SizedBox(height: 10),
          Text(
            "Let's add the finishing touch. What shall we call you?",
            textAlign: TextAlign.center,
            style: GoogleFonts.outfit(
              fontSize: 15.5,
              color: AppColors.textSecondary,
            ),
          ),
          const SizedBox(height: 30),
          Container(
            decoration: BoxDecoration(
              gradient: AppColors.cardSheen,
              borderRadius: BorderRadius.circular(22),
              border: Border.all(color: AppColors.border, width: 1.3),
              boxShadow: AppColors.softShadow,
            ),
            child: TextField(
              controller: _nameController,
              cursorColor: AppColors.primary,
              style: GoogleFonts.outfit(
                color: AppColors.textPrimary,
                fontWeight: FontWeight.bold,
                fontSize: 18,
              ),
              decoration: InputDecoration(
                contentPadding:
                    const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
                hintText: "Enter your name...",
                hintStyle: GoogleFonts.outfit(
                  color: AppColors.textSecondary.withOpacity(0.6),
                  fontWeight: FontWeight.normal,
                ),
                border: InputBorder.none,
                prefixIcon: const Icon(Icons.person_outline_rounded,
                    color: AppColors.primary),
              ),
            ),
          ),
          const SizedBox(height: 16),
          Text(
            "Don't worry, you can change this at any time in your profile settings.",
            textAlign: TextAlign.center,
            style: GoogleFonts.outfit(
              fontSize: 12,
              color: AppColors.textSecondary,
            ),
          ),
        ],
      ),
    );
  }

  // Shared scaffold for steps with a title + subtitle
  Widget _stepScaffold({
    required String title,
    required String subtitle,
    required Widget child,
    bool expandChild = false,
  }) {
    final header = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: GoogleFonts.playfairDisplay(
            fontSize: 31,
            fontWeight: FontWeight.bold,
            color: AppColors.textPrimary,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          subtitle,
          style: GoogleFonts.outfit(
            fontSize: 15.5,
            height: 1.4,
            color: AppColors.textSecondary,
          ),
        ),
        const SizedBox(height: 28),
      ],
    );

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24.0),
      child: expandChild
          ? Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 8),
                header,
                Expanded(child: child),
              ],
            )
          : Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [header, child],
            ),
    );
  }
}
