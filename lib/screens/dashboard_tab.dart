import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme/colors.dart';
import '../widgets/botanical_background.dart';
import '../widgets/ui_components.dart';
import 'cooking_screen.dart';

class DashboardTab extends StatelessWidget {
  final String userName;

  const DashboardTab({super.key, required this.userName});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BotanicalBackground(
        child: SafeArea(
          bottom: false,
          child: SingleChildScrollView(
            physics: const BouncingScrollPhysics(),
            padding:
                const EdgeInsets.only(left: 20, right: 20, top: 12, bottom: 110),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildHeader(context),
                const SizedBox(height: 22),
                _buildStatsRow(),
                const SizedBox(height: 28),
                const SectionHeading(title: "Explore Categories"),
                const SizedBox(height: 16),
                _buildCategoriesRow(context),
                const SizedBox(height: 28),
                _buildDailyRecommendationHero(context),
                const SizedBox(height: 30),
                SectionHeading(
                  title: "My Cookbook Essentials",
                  trailing: _seeAll(),
                ),
                const SizedBox(height: 16),
                _buildSavedRecipesRow(context),
                const SizedBox(height: 30),
                SectionHeading(
                  title: "Trending This Week 🔥",
                  trailing: _seeAll(),
                ),
                const SizedBox(height: 16),
                _buildTrendingList(context),
                const SizedBox(height: 30),
                const SectionHeading(title: "AI Nutrition Tailoring"),
                const SizedBox(height: 16),
                _buildNutritionSuggestionCard(context),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _seeAll() => Row(
        children: [
          Text(
            "See all",
            style: GoogleFonts.outfit(
              fontSize: 13,
              fontWeight: FontWeight.w600,
              color: AppColors.primary,
            ),
          ),
          const SizedBox(width: 2),
          const Icon(Icons.arrow_forward_rounded,
              color: AppColors.primary, size: 16),
        ],
      );

  Widget _buildHeader(BuildContext context) {
    return Row(
      children: [
        // Gradient avatar
        Container(
          width: 52,
          height: 52,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            gradient: AppColors.primaryGradient,
            boxShadow: AppColors.glow(AppColors.primary, opacity: 0.3),
          ),
          alignment: Alignment.center,
          child: Text(
            userName.isNotEmpty ? userName[0].toUpperCase() : 'C',
            style: GoogleFonts.playfairDisplay(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
        ),
        const SizedBox(width: 14),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Good morning,",
                style: GoogleFonts.outfit(
                  fontSize: 14,
                  color: AppColors.textSecondary,
                  fontWeight: FontWeight.w500,
                ),
              ),
              const SizedBox(height: 1),
              Text(
                "Chef $userName 🧑‍🍳",
                style: GoogleFonts.playfairDisplay(
                  fontSize: 25,
                  fontWeight: FontWeight.bold,
                  color: AppColors.textPrimary,
                ),
              ),
            ],
          ),
        ),
        Container(
          width: 46,
          height: 46,
          decoration: BoxDecoration(
            color: Colors.white,
            shape: BoxShape.circle,
            border: Border.all(color: AppColors.border, width: 1.3),
            boxShadow: AppColors.softShadow,
          ),
          child: Stack(
            alignment: Alignment.center,
            children: [
              const Icon(Icons.notifications_none_rounded,
                  color: AppColors.textPrimary, size: 22),
              Positioned(
                top: 12,
                right: 13,
                child: Container(
                  width: 8,
                  height: 8,
                  decoration: const BoxDecoration(
                    color: AppColors.primary,
                    shape: BoxShape.circle,
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildStatsRow() {
    return Row(
      children: [
        _statCard("🔥", "6", "Day streak", AppColors.primary),
        const SizedBox(width: 12),
        _statCard("📖", "24", "Recipes", AppColors.secondary),
        const SizedBox(width: 12),
        _statCard("⏱️", "355", "Minutes", AppColors.medinaGold),
      ],
    );
  }

  Widget _statCard(String emoji, String value, String label, Color color) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 12),
        decoration: BoxDecoration(
          gradient: AppColors.cardSheen,
          borderRadius: BorderRadius.circular(22),
          border: Border.all(color: AppColors.border, width: 1.3),
          boxShadow: AppColors.softShadow,
        ),
        child: Column(
          children: [
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: color.withOpacity(0.10),
                shape: BoxShape.circle,
              ),
              alignment: Alignment.center,
              child: Text(emoji, style: const TextStyle(fontSize: 19)),
            ),
            const SizedBox(height: 10),
            Text(
              value,
              style: GoogleFonts.spaceGrotesk(
                fontSize: 19,
                fontWeight: FontWeight.bold,
                color: AppColors.textPrimary,
              ),
            ),
            const SizedBox(height: 1),
            Text(
              label,
              style: GoogleFonts.outfit(
                fontSize: 11.5,
                color: AppColors.textSecondary,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCategoriesRow(BuildContext context) {
    final categories = [
      {'label': 'Pasta', 'image': 'assets/images/tuscan_pasta.png'},
      {'label': 'Gnocchi', 'image': 'assets/images/avocado_gnocchi.png'},
      {'label': 'Brunch', 'image': 'assets/images/tomato_shakshuka.png'},
      {'label': 'Salads', 'image': 'assets/images/caprese_salad.png'},
      {'label': 'Veggie', 'image': 'assets/images/herbed_mushrooms.png'},
    ];

    return SizedBox(
      height: 104,
      child: ListView.builder(
        physics: const BouncingScrollPhysics(),
        scrollDirection: Axis.horizontal,
        itemCount: categories.length,
        itemBuilder: (context, index) {
          final cat = categories[index];
          return Container(
            width: 80,
            margin: const EdgeInsets.only(right: 16),
            child: Column(
              children: [
                Container(
                  padding: const EdgeInsets.all(3),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: AppColors.primaryGradient,
                    boxShadow: AppColors.glow(AppColors.primary, opacity: 0.22),
                  ),
                  child: Container(
                    padding: const EdgeInsets.all(3),
                    decoration: const BoxDecoration(
                      shape: BoxShape.circle,
                      color: Colors.white,
                    ),
                    child: CircleAvatar(
                      radius: 30,
                      backgroundImage: AssetImage(cat['image']!),
                    ),
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  cat['label']!,
                  style: GoogleFonts.outfit(
                    fontSize: 12.5,
                    fontWeight: FontWeight.w600,
                    color: AppColors.textPrimary,
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildDailyRecommendationHero(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        gradient: AppColors.cardSheen,
        borderRadius: BorderRadius.circular(28),
        border: Border.all(color: AppColors.border, width: 1.4),
        boxShadow: AppColors.liftedShadow,
      ),
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Image header with gradient scrim
          Stack(
            children: [
              Container(
                height: 200,
                width: double.infinity,
                decoration: const BoxDecoration(
                  image: DecorationImage(
                    image: AssetImage('assets/images/tuscan_pasta.png'),
                    fit: BoxFit.cover,
                  ),
                ),
              ),
              Positioned.fill(
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [
                        Colors.transparent,
                        Colors.black.withOpacity(0.05),
                        Colors.black.withOpacity(0.55),
                      ],
                    ),
                  ),
                ),
              ),
              Positioned(
                left: 16,
                top: 16,
                child: Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
                  decoration: BoxDecoration(
                    gradient: AppColors.goldGradient,
                    borderRadius: BorderRadius.circular(14),
                    boxShadow: AppColors.glow(AppColors.medinaGold, opacity: 0.4),
                  ),
                  child: Text(
                    "⭐ TODAY'S SPECIAL",
                    style: GoogleFonts.outfit(
                      color: Colors.white,
                      fontSize: 11.5,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 0.5,
                    ),
                  ),
                ),
              ),
              Positioned(
                left: 18,
                right: 18,
                bottom: 14,
                child: Text(
                  "Tuscan Garlic Herb Pasta",
                  style: GoogleFonts.playfairDisplay(
                    fontSize: 25,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                    shadows: [
                      Shadow(
                          color: Colors.black.withOpacity(0.4),
                          blurRadius: 12),
                    ],
                  ),
                ),
              ),
            ],
          ),

          Padding(
            padding: const EdgeInsets.all(22.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    const SoftTag(
                      text: "Intermediate",
                      color: AppColors.secondary,
                      icon: Icons.bar_chart_rounded,
                    ),
                    const SizedBox(width: 8),
                    const SoftTag(
                      text: "35 mins",
                      color: AppColors.primary,
                      icon: Icons.timer_outlined,
                    ),
                    const Spacer(),
                    Row(
                      children: [
                        const Icon(Icons.star_rounded,
                            color: AppColors.medinaGold, size: 18),
                        const SizedBox(width: 3),
                        Text(
                          "4.9",
                          style: GoogleFonts.spaceGrotesk(
                            fontSize: 13,
                            fontWeight: FontWeight.bold,
                            color: AppColors.textPrimary,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
                const SizedBox(height: 14),
                Text(
                  "A silky cream sauce loaded with fresh basil leaves, roasted tomato slices, and toasted garlic cloves tossed in freshly boiled penne.",
                  style: GoogleFonts.outfit(
                    fontSize: 14,
                    height: 1.5,
                    color: AppColors.textSecondary,
                  ),
                ),
                const SizedBox(height: 20),
                GradientButton(
                  label: "Start Cooking",
                  icon: Icons.local_fire_department_rounded,
                  onPressed: () {
                    Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (context) => const CookingScreen(
                          recipeTitle: "Tuscan Garlic Pasta",
                          steps: [
                            "Bring a large pot of salted water to a rolling boil and cook the penne pasta until al dente.",
                            "Heat the olive oil in a skillet and pan-sear minced garlic cloves until fragrant and lightly gold.",
                            "Add roasted tomatoes and sliced fresh basil leaves into the pan, tossing to coat with hot garlic oil.",
                            "Simmer the cream sauce base, then add the boiled pasta directly into the skillet, stirring to combine.",
                            "Garnish with additional basil leaves and grated parmesan cheese. Serve immediately."
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSavedRecipesRow(BuildContext context) {
    final List<Map<String, String>> recipes = [
      {
        'title': 'Creamy Avocado Gnocchi',
        'time': '15m',
        'image': 'assets/images/avocado_gnocchi.png',
      },
      {
        'title': 'Herbed Mushrooms',
        'time': '20m',
        'image': 'assets/images/herbed_mushrooms.png',
      },
      {
        'title': 'Roasted Tomato Shakshuka',
        'time': '25m',
        'image': 'assets/images/tomato_shakshuka.png',
      },
      {
        'title': 'Fresh Basil Caprese',
        'time': '10m',
        'image': 'assets/images/caprese_salad.png',
      },
      {
        'title': 'Tuscan Garlic Herb Pasta',
        'time': '35m',
        'image': 'assets/images/tuscan_pasta.png',
      },
      {
        'title': 'Garden Veggie Skillet',
        'time': '18m',
        'image': 'assets/images/herbed_mushrooms.png',
      },
    ];

    return SizedBox(
      height: 232,
      child: ListView.builder(
        physics: const BouncingScrollPhysics(),
        scrollDirection: Axis.horizontal,
        itemCount: recipes.length,
        itemBuilder: (context, index) {
          final recipe = recipes[index];
          return Container(
            width: 176,
            margin: const EdgeInsets.only(right: 16, bottom: 8),
            decoration: BoxDecoration(
              color: AppColors.cardBg,
              borderRadius: BorderRadius.circular(24),
              border: Border.all(color: AppColors.border, width: 1.3),
              boxShadow: AppColors.softShadow,
            ),
            clipBehavior: Clip.antiAlias,
            child: InkWell(
              onTap: () {
                Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (context) => CookingScreen(
                      recipeTitle: recipe['title']!,
                      steps: const [
                        "Prep all the raw ingredients and clean your workspace.",
                        "Gently cook base ingredients over medium heat to extract core aromatic notes.",
                        "Stir frequently while slowly reducing liquid bases to double flavor profile.",
                        "Season to taste with sea salt, ground pepper, and fresh local herbs.",
                        "Plate beautifully and enjoy while fresh!"
                      ],
                    ),
                  ),
                );
              },
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Stack(
                    children: [
                      Container(
                        height: 124,
                        width: double.infinity,
                        decoration: BoxDecoration(
                          image: DecorationImage(
                            image: AssetImage(recipe['image']!),
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                      Positioned(
                        top: 10,
                        right: 10,
                        child: Container(
                          padding: const EdgeInsets.all(7),
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.92),
                            shape: BoxShape.circle,
                          ),
                          child: const Icon(Icons.favorite_rounded,
                              size: 15, color: AppColors.primary),
                        ),
                      ),
                      Positioned(
                        left: 10,
                        bottom: 10,
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 9, vertical: 5),
                          decoration: BoxDecoration(
                            color: Colors.black.withOpacity(0.55),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Row(
                            children: [
                              const Icon(Icons.schedule,
                                  size: 12, color: Colors.white),
                              const SizedBox(width: 4),
                              Text(
                                recipe['time']!,
                                style: GoogleFonts.spaceGrotesk(
                                  fontSize: 11,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.white,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(14, 12, 14, 12),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          recipe['title']!,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: GoogleFonts.playfairDisplay(
                            fontWeight: FontWeight.bold,
                            fontSize: 15.5,
                            height: 1.2,
                            color: AppColors.textPrimary,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Row(
                          children: [
                            const Icon(Icons.star_rounded,
                                size: 14, color: AppColors.medinaGold),
                            const SizedBox(width: 3),
                            Text(
                              "4.${8 - index}",
                              style: GoogleFonts.spaceGrotesk(
                                fontSize: 11.5,
                                fontWeight: FontWeight.bold,
                                color: AppColors.textSecondary,
                              ),
                            ),
                            const SizedBox(width: 10),
                            const Icon(Icons.local_fire_department_rounded,
                                size: 14, color: AppColors.primary),
                            const SizedBox(width: 3),
                            Text(
                              "Easy",
                              style: GoogleFonts.outfit(
                                fontSize: 11.5,
                                fontWeight: FontWeight.w600,
                                color: AppColors.textSecondary,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildTrendingList(BuildContext context) {
    final trending = [
      {
        'title': 'Roasted Tomato Shakshuka',
        'desc': 'Poached eggs in spiced tomato sauce',
        'time': '25m',
        'kcal': '320',
        'rating': '4.9',
        'tag': 'Brunch',
        'image': 'assets/images/tomato_shakshuka.png',
      },
      {
        'title': 'Creamy Avocado Gnocchi',
        'desc': 'Silky avocado sauce over pillowy gnocchi',
        'time': '15m',
        'kcal': '410',
        'rating': '4.8',
        'tag': 'Vegan',
        'image': 'assets/images/avocado_gnocchi.png',
      },
      {
        'title': 'Herbed Forest Mushrooms',
        'desc': 'Garlic butter mushrooms with thyme',
        'time': '20m',
        'kcal': '260',
        'rating': '4.7',
        'tag': 'Keto',
        'image': 'assets/images/herbed_mushrooms.png',
      },
    ];

    return Column(
      children: List.generate(trending.length, (index) {
        final r = trending[index];
        return Padding(
          padding: const EdgeInsets.only(bottom: 14),
          child: Container(
            decoration: BoxDecoration(
              gradient: AppColors.cardSheen,
              borderRadius: BorderRadius.circular(22),
              border: Border.all(color: AppColors.border, width: 1.3),
              boxShadow: AppColors.softShadow,
            ),
            clipBehavior: Clip.antiAlias,
            child: InkWell(
              onTap: () {
                Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (context) => CookingScreen(
                      recipeTitle: r['title']!,
                      steps: const [
                        "Prep and measure all the fresh ingredients neatly.",
                        "Build the aromatic base over medium heat until fragrant.",
                        "Add the main components and let the flavors meld together.",
                        "Season carefully and adjust to taste with fresh herbs.",
                        "Plate with care and serve warm. Enjoy!"
                      ],
                    ),
                  ),
                );
              },
              child: Padding(
                padding: const EdgeInsets.all(10),
                child: Row(
                  children: [
                    // Thumbnail with rank badge
                    Stack(
                      children: [
                        Container(
                          width: 92,
                          height: 92,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(16),
                            image: DecorationImage(
                              image: AssetImage(r['image']!),
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),
                        Positioned(
                          top: 6,
                          left: 6,
                          child: Container(
                            width: 22,
                            height: 22,
                            decoration: BoxDecoration(
                              gradient: AppColors.primaryGradient,
                              shape: BoxShape.circle,
                              border: Border.all(color: Colors.white, width: 1.5),
                            ),
                            alignment: Alignment.center,
                            child: Text(
                              "${index + 1}",
                              style: GoogleFonts.spaceGrotesk(
                                fontSize: 11,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(width: 14),
                    // Details
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Expanded(
                                child: Text(
                                  r['title']!,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: GoogleFonts.playfairDisplay(
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold,
                                    color: AppColors.textPrimary,
                                  ),
                                ),
                              ),
                              const Icon(Icons.bookmark_border_rounded,
                                  size: 19, color: AppColors.textSecondary),
                            ],
                          ),
                          const SizedBox(height: 3),
                          Text(
                            r['desc']!,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: GoogleFonts.outfit(
                              fontSize: 12.5,
                              color: AppColors.textSecondary,
                            ),
                          ),
                          const SizedBox(height: 10),
                          FittedBox(
                            fit: BoxFit.scaleDown,
                            alignment: Alignment.centerLeft,
                            child: Row(
                              children: [
                                _metaChip(Icons.star_rounded, r['rating']!,
                                    AppColors.medinaGold),
                                const SizedBox(width: 10),
                                _metaChip(Icons.schedule_rounded, r['time']!,
                                    AppColors.textSecondary),
                                const SizedBox(width: 10),
                                _metaChip(Icons.local_fire_department_rounded,
                                    "${r['kcal']} kcal", AppColors.primary),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      }),
    );
  }

  Widget _metaChip(IconData icon, String text, Color color) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 14, color: color),
        const SizedBox(width: 3),
        Text(
          text,
          style: GoogleFonts.spaceGrotesk(
            fontSize: 11.5,
            fontWeight: FontWeight.bold,
            color: AppColors.textSecondary,
          ),
        ),
      ],
    );
  }

  Widget _buildNutritionSuggestionCard(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            AppColors.secondary.withOpacity(0.10),
            AppColors.secondary.withOpacity(0.03),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: AppColors.secondary.withOpacity(0.22), width: 1.3),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Stack(
            children: [
              Container(
                width: 70,
                height: 70,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(18),
                  image: const DecorationImage(
                    image: AssetImage('assets/images/avocado_gnocchi.png'),
                    fit: BoxFit.cover,
                  ),
                  border: Border.all(
                      color: AppColors.secondary.withOpacity(0.25), width: 1.4),
                  boxShadow: AppColors.softShadow,
                ),
              ),
              Positioned(
                bottom: -4,
                right: -4,
                child: Container(
                  padding: const EdgeInsets.all(5),
                  decoration: BoxDecoration(
                    gradient: AppColors.secondaryGradient,
                    shape: BoxShape.circle,
                    border: Border.all(color: Colors.white, width: 2),
                  ),
                  child: const Icon(Icons.eco_rounded,
                      color: Colors.white, size: 13),
                ),
              ),
            ],
          ),
          const SizedBox(width: 18),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Green Basil Pesto Gnocchi",
                  style: GoogleFonts.playfairDisplay(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: AppColors.textPrimary,
                  ),
                ),
                const SizedBox(height: 5),
                Text(
                  "Based on your dietary profile, this high-fiber dish fulfills 35% of your recommended greens intake.",
                  style: GoogleFonts.outfit(
                    fontSize: 13,
                    color: AppColors.textSecondary,
                    height: 1.45,
                  ),
                ),
                const SizedBox(height: 14),
                Row(
                  children: const [
                    SoftTag(
                        text: "24g Protein",
                        color: AppColors.secondary,
                        fontSize: 11.5),
                    SizedBox(width: 8),
                    SoftTag(
                        text: "380 kcal",
                        color: AppColors.medinaGold,
                        fontSize: 11.5),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
