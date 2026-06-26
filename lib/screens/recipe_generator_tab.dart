import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme/colors.dart';
import '../widgets/botanical_background.dart';
import '../widgets/custom_painters.dart';
import '../widgets/ui_components.dart';
import 'cooking_screen.dart';

class RecipeGeneratorTab extends StatefulWidget {
  const RecipeGeneratorTab({super.key});

  @override
  State<RecipeGeneratorTab> createState() => _RecipeGeneratorTabState();
}

class _RecipeGeneratorTabState extends State<RecipeGeneratorTab>
    with SingleTickerProviderStateMixin {
  late AnimationController _steamController;
  final List<Map<String, String>> _availableIngredients = [
    {'name': 'Tomato', 'emoji': '🍅'},
    {'name': 'Garlic', 'emoji': '🧄'},
    {'name': 'Basil', 'emoji': '🌿'},
    {'name': 'Pasta', 'emoji': '🍝'},
    {'name': 'Olive Oil', 'emoji': '🫒'},
    {'name': 'Mushroom', 'emoji': '🍄'},
    {'name': 'Cheese', 'emoji': '🧀'},
  ];

  final List<Map<String, String>> _potIngredients = [];
  bool _isDraggingOver = false;

  @override
  void initState() {
    super.initState();
    _steamController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )..repeat();
  }

  @override
  void dispose() {
    _steamController.dispose();
    super.dispose();
  }

  void _addIngredient(Map<String, String> ingredient) {
    if (!_potIngredients.any((e) => e['name'] == ingredient['name'])) {
      setState(() => _potIngredients.add(ingredient));
    }
  }

  void _removeIngredient(int index) =>
      setState(() => _potIngredients.removeAt(index));

  void _clearPot() => setState(() => _potIngredients.clear());

  void _generateRecipe() {
    if (_potIngredients.isEmpty) return;

    final names = _potIngredients.map((e) => e['name']).toList();
    String title = "Chef's Garden Medley";
    List<String> steps = [
      "Prep your freshly selected workspace ingredients.",
      "Heat a large cooking pot and drizzle olive oil gently.",
      "Combine all your virtual ingredients inside the pot, stirring over medium heat.",
      "Add fresh seasonings and simmer for 15 minutes to reduce liquid.",
      "Serve warm and garnish with fresh herbs!"
    ];

    if (names.contains('Tomato') &&
        names.contains('Basil') &&
        names.contains('Pasta')) {
      title = "Tomato Basil Pasta";
      steps = [
        "Boil pasta in a pot of salted water until al dente, then drain and set aside.",
        "Mince fresh garlic and sauté in a skillet with olive oil until fragrant.",
        "Add crushed tomatoes and a pinch of salt. Simmer for 10 minutes.",
        "Toss the pasta and fresh basil leaves into the sauce, coating evenly.",
        "Serve warm, topped with grated cheese."
      ];
    } else if (names.contains('Mushroom') &&
        names.contains('Cheese') &&
        names.contains('Pasta')) {
      title = "Creamy Mushroom Pasta";
      steps = [
        "Cook pasta until tender. Meanwhile, clean and slice your fresh mushrooms.",
        "Sauté mushrooms and minced garlic in olive oil until golden brown.",
        "Reduce heat, pour in light cream base and melt the grated cheese.",
        "Toss the pasta into the creamy mushroom pan and fold gently.",
        "Top with fresh basil and cracked black pepper before serving."
      ];
    } else if (names.contains('Tomato') &&
        names.contains('Cheese') &&
        names.contains('Olive Oil')) {
      title = "Caprese Skillet Melt";
      steps = [
        "Slice fresh tomatoes and grate cheese of choice.",
        "Warm olive oil in a cast-iron skillet, adding sliced tomatoes to blister slightly.",
        "Layer fresh basil leaves and cheese on top of the tomatoes.",
        "Cover the pan with a lid for 3 minutes until cheese is fully melted.",
        "Drizzle extra olive oil and serve with warm rustic bread slices."
      ];
    }

    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (context) => CookingScreen(recipeTitle: title, steps: steps),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BotanicalBackground(
        child: SafeArea(
          bottom: false,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header
              Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 24.0, vertical: 16.0),
                child: Row(
                  children: [
                    const GradientIconBadge(
                      icon: Icons.soup_kitchen_rounded,
                      size: 50,
                    ),
                    const SizedBox(width: 14),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Pantry Workspace",
                          style: GoogleFonts.outfit(
                            fontSize: 13,
                            color: AppColors.textSecondary,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        Text(
                          "Virtual Cooking Pot",
                          style: GoogleFonts.playfairDisplay(
                            fontSize: 25,
                            fontWeight: FontWeight.bold,
                            color: AppColors.textPrimary,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              // Pot Area (drag target)
              Expanded(
                flex: 4,
                child: DragTarget<Map<String, String>>(
                  onWillAcceptWithDetails: (_) {
                    setState(() => _isDraggingOver = true);
                    return true;
                  },
                  onLeave: (_) => setState(() => _isDraggingOver = false),
                  onAcceptWithDetails: (details) {
                    setState(() => _isDraggingOver = false);
                    _addIngredient(details.data);
                  },
                  builder: (context, candidateData, rejectedData) {
                    final hasIngredients = _potIngredients.isNotEmpty;
                    return Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Center(
                          child: AnimatedBuilder(
                            animation: _steamController,
                            builder: (context, child) {
                              return CustomPaint(
                                size: const Size(220, 200),
                                painter: VirtualCookingPotPainter(
                                  isHovered:
                                      _isDraggingOver || hasIngredients,
                                  glowColor: _isDraggingOver
                                      ? AppColors.secondary
                                      : AppColors.primary,
                                  steamAnimationValue: _steamController.value,
                                ),
                              );
                            },
                          ),
                        ),
                        const SizedBox(height: 14),
                        if (hasIngredients) ...[
                          Text(
                            "Ingredients in Pot",
                            style: GoogleFonts.outfit(
                              fontWeight: FontWeight.w600,
                              fontSize: 13,
                              color: AppColors.textSecondary,
                            ),
                          ),
                          const SizedBox(height: 10),
                          SizedBox(
                            height: 40,
                            child: ListView.builder(
                              physics: const BouncingScrollPhysics(),
                              scrollDirection: Axis.horizontal,
                              padding:
                                  const EdgeInsets.symmetric(horizontal: 24),
                              itemCount: _potIngredients.length,
                              itemBuilder: (context, index) {
                                final ing = _potIngredients[index];
                                return Container(
                                  margin: const EdgeInsets.only(right: 8),
                                  padding: const EdgeInsets.only(
                                      left: 12, right: 6, top: 6, bottom: 6),
                                  decoration: BoxDecoration(
                                    gradient: AppColors.primaryGradient,
                                    borderRadius: BorderRadius.circular(16),
                                    boxShadow: AppColors.glow(AppColors.primary,
                                        opacity: 0.22),
                                  ),
                                  child: Row(
                                    children: [
                                      Text(
                                        "${ing['emoji']} ${ing['name']}",
                                        style: GoogleFonts.outfit(
                                          fontSize: 13,
                                          fontWeight: FontWeight.w600,
                                          color: Colors.white,
                                        ),
                                      ),
                                      const SizedBox(width: 4),
                                      GestureDetector(
                                        onTap: () => _removeIngredient(index),
                                        child: Icon(Icons.cancel,
                                            size: 17,
                                            color:
                                                Colors.white.withOpacity(0.85)),
                                      ),
                                    ],
                                  ),
                                );
                              },
                            ),
                          ),
                        ] else ...[
                          Padding(
                            padding:
                                const EdgeInsets.symmetric(horizontal: 40),
                            child: Text(
                              "Drag ingredients or tap below to toss into the pot!",
                              textAlign: TextAlign.center,
                              style: GoogleFonts.outfit(
                                fontSize: 14,
                                color: AppColors.textSecondary,
                              ),
                            ),
                          ),
                        ],
                      ],
                    );
                  },
                ),
              ),

              // Shelf area as a sheet
              Expanded(
                flex: 3,
                child: Container(
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.7),
                    borderRadius: const BorderRadius.vertical(
                        top: Radius.circular(30)),
                    border: Border.all(color: AppColors.border, width: 1.3),
                    boxShadow: AppColors.softShadow,
                  ),
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(24, 20, 24, 0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            const SectionHeading(
                                title: "Ingredient Shelf", fontSize: 19),
                            if (_potIngredients.isNotEmpty)
                              GestureDetector(
                                onTap: _clearPot,
                                child: Row(
                                  children: [
                                    const Icon(Icons.refresh_rounded,
                                        size: 16, color: AppColors.primary),
                                    const SizedBox(width: 3),
                                    Text(
                                      "Clear",
                                      style: GoogleFonts.outfit(
                                        color: AppColors.primary,
                                        fontWeight: FontWeight.bold,
                                        fontSize: 13,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                          ],
                        ),
                        const SizedBox(height: 14),
                        Expanded(
                          child: SingleChildScrollView(
                            physics: const BouncingScrollPhysics(),
                            child: Wrap(
                              spacing: 10,
                              runSpacing: 12,
                              children: _availableIngredients.map((ing) {
                                final isAdded = _potIngredients
                                    .any((e) => e['name'] == ing['name']);
                                final chip = _shelfChip(ing, isAdded);
                                return Draggable<Map<String, String>>(
                                  data: ing,
                                  feedback: Material(
                                    color: Colors.transparent,
                                    child: Opacity(opacity: 0.85, child: chip),
                                  ),
                                  childWhenDragging:
                                      Opacity(opacity: 0.35, child: chip),
                                  child: GestureDetector(
                                    onTap: () => _addIngredient(ing),
                                    child: chip,
                                  ),
                                );
                              }).toList(),
                            ),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.only(bottom: 80, top: 4),
                          child: GradientButton(
                            label: _potIngredients.isEmpty
                                ? "Add ingredients to start"
                                : "Generate Recipe (${_potIngredients.length})",
                            icon: Icons.auto_awesome_rounded,
                            onPressed: _potIngredients.isEmpty
                                ? null
                                : _generateRecipe,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _shelfChip(Map<String, String> ing, bool isAdded) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 11),
      decoration: BoxDecoration(
        color: isAdded ? AppColors.primary.withOpacity(0.08) : AppColors.cardBg,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          color: isAdded ? AppColors.primary.withOpacity(0.4) : AppColors.border,
          width: 1.3,
        ),
        boxShadow: isAdded ? null : AppColors.softShadow,
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(ing['emoji']!, style: const TextStyle(fontSize: 18)),
          const SizedBox(width: 8),
          Text(
            ing['name']!,
            style: GoogleFonts.outfit(
              fontSize: 14,
              fontWeight: isAdded ? FontWeight.bold : FontWeight.w500,
              color: isAdded ? AppColors.primary : AppColors.textPrimary,
            ),
          ),
          if (isAdded) ...[
            const SizedBox(width: 6),
            const Icon(Icons.check_circle_rounded,
                size: 15, color: AppColors.primary),
          ],
        ],
      ),
    );
  }
}
