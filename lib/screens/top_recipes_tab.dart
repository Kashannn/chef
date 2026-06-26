import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme/colors.dart';
import '../widgets/botanical_background.dart';
import '../widgets/ui_components.dart';
import 'cooking_screen.dart';

class TopRecipesTab extends StatefulWidget {
  const TopRecipesTab({super.key});

  @override
  State<TopRecipesTab> createState() => _TopRecipesTabState();
}

class _TopRecipesTabState extends State<TopRecipesTab> {
  int _selectedFilter = 0;
  final List<String> _filters = ['All', 'Trending', 'Quick', 'Vegan', 'Keto'];

  // Top ranking recipe data
  final List<Map<String, String>> _ranked = [
    {
      'title': 'Tuscan Garlic Herb Pasta',
      'chef': 'Chef Marco',
      'rating': '4.9',
      'reviews': '1.2k',
      'time': '35m',
      'kcal': '520',
      'tag': 'Italian',
      'image': 'assets/images/tuscan_pasta.png',
    },
    {
      'title': 'Roasted Tomato Shakshuka',
      'chef': 'Chef Layla',
      'rating': '4.9',
      'reviews': '980',
      'time': '25m',
      'kcal': '320',
      'tag': 'Brunch',
      'image': 'assets/images/tomato_shakshuka.png',
    },
    {
      'title': 'Creamy Avocado Gnocchi',
      'chef': 'Chef Sofia',
      'rating': '4.8',
      'reviews': '870',
      'time': '15m',
      'kcal': '410',
      'tag': 'Vegan',
      'image': 'assets/images/avocado_gnocchi.png',
    },
    {
      'title': 'Fresh Basil Caprese',
      'chef': 'Chef Antonio',
      'rating': '4.8',
      'reviews': '760',
      'time': '10m',
      'kcal': '240',
      'tag': 'Salad',
      'image': 'assets/images/caprese_salad.png',
    },
    {
      'title': 'Herbed Forest Mushrooms',
      'chef': 'Chef Noah',
      'rating': '4.7',
      'reviews': '690',
      'time': '20m',
      'kcal': '260',
      'tag': 'Keto',
      'image': 'assets/images/herbed_mushrooms.png',
    },
    {
      'title': 'Garden Pesto Gnocchi',
      'chef': 'Chef Mia',
      'rating': '4.6',
      'reviews': '540',
      'time': '18m',
      'kcal': '380',
      'tag': 'Vegan',
      'image': 'assets/images/avocado_gnocchi.png',
    },
    {
      'title': 'Tuscan Cream Penne',
      'chef': 'Chef Elena',
      'rating': '4.6',
      'reviews': '500',
      'time': '30m',
      'kcal': '560',
      'tag': 'Italian',
      'image': 'assets/images/tuscan_pasta.png',
    },
  ];

  void _openRecipe(String title) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (context) => CookingScreen(
          recipeTitle: title,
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
  }

  @override
  Widget build(BuildContext context) {
    final champion = _ranked.first;
    final rest = _ranked.sublist(1);

    return Scaffold(
      body: BotanicalBackground(
        child: SafeArea(
          bottom: false,
          child: SingleChildScrollView(
            physics: const BouncingScrollPhysics(),
            padding:
                const EdgeInsets.only(left: 20, right: 20, top: 14, bottom: 110),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildHeader(),
                const SizedBox(height: 20),
                _buildFilters(),
                const SizedBox(height: 22),
                _buildChampionCard(champion),
                const SizedBox(height: 28),
                const SectionHeading(title: "Leaderboard"),
                const SizedBox(height: 16),
                ...List.generate(
                  rest.length,
                  (i) => _buildRankRow(rest[i], i + 2),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Top Ranked 🏆",
                style: GoogleFonts.playfairDisplay(
                  fontSize: 27,
                  fontWeight: FontWeight.bold,
                  color: AppColors.textPrimary,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                "This week's most loved recipes",
                style: GoogleFonts.outfit(
                  fontSize: 14,
                  color: AppColors.textSecondary,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ),
        Container(
          width: 50,
          height: 50,
          decoration: BoxDecoration(
            gradient: AppColors.goldGradient,
            borderRadius: BorderRadius.circular(16),
            boxShadow: AppColors.glow(AppColors.medinaGold, opacity: 0.34),
          ),
          child: const Icon(Icons.emoji_events_rounded,
              color: Colors.white, size: 26),
        ),
      ],
    );
  }

  Widget _buildFilters() {
    return SizedBox(
      height: 40,
      child: ListView.builder(
        physics: const BouncingScrollPhysics(),
        scrollDirection: Axis.horizontal,
        itemCount: _filters.length,
        itemBuilder: (context, index) {
          final isSelected = _selectedFilter == index;
          return GestureDetector(
            onTap: () => setState(() => _selectedFilter = index),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 220),
              margin: const EdgeInsets.only(right: 10),
              padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 9),
              decoration: BoxDecoration(
                gradient: isSelected ? AppColors.primaryGradient : null,
                color: isSelected ? null : Colors.white,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(
                  color: isSelected ? AppColors.primary : AppColors.border,
                  width: 1.3,
                ),
                boxShadow: isSelected
                    ? AppColors.glow(AppColors.primary, opacity: 0.26)
                    : AppColors.softShadow,
              ),
              alignment: Alignment.center,
              child: Text(
                _filters[index],
                style: GoogleFonts.outfit(
                  fontSize: 13.5,
                  fontWeight: FontWeight.bold,
                  color: isSelected ? Colors.white : AppColors.textSecondary,
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildChampionCard(Map<String, String> r) {
    return GestureDetector(
      onTap: () => _openRecipe(r['title']!),
      child: Container(
        decoration: BoxDecoration(
          gradient: AppColors.cardSheen,
          borderRadius: BorderRadius.circular(28),
          border: Border.all(color: AppColors.medinaGold.withOpacity(0.5), width: 1.6),
          boxShadow: AppColors.liftedShadow,
        ),
        clipBehavior: Clip.antiAlias,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              children: [
                Container(
                  height: 200,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    image: DecorationImage(
                      image: AssetImage(r['image']!),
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
                          Colors.black.withOpacity(0.08),
                          Colors.black.withOpacity(0.6),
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
                      boxShadow:
                          AppColors.glow(AppColors.medinaGold, opacity: 0.4),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(Icons.workspace_premium_rounded,
                            color: Colors.white, size: 15),
                        const SizedBox(width: 5),
                        Text(
                          "#1 RECIPE OF THE WEEK",
                          style: GoogleFonts.outfit(
                            color: Colors.white,
                            fontSize: 11.5,
                            fontWeight: FontWeight.bold,
                            letterSpacing: 0.4,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                Positioned(
                  left: 18,
                  right: 18,
                  bottom: 14,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        r['title']!,
                        style: GoogleFonts.playfairDisplay(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                          shadows: [
                            Shadow(
                                color: Colors.black.withOpacity(0.45),
                                blurRadius: 12),
                          ],
                        ),
                      ),
                      const SizedBox(height: 4),
                      Row(
                        children: [
                          const Icon(Icons.restaurant_menu_rounded,
                              color: Colors.white, size: 14),
                          const SizedBox(width: 5),
                          Text(
                            "by ${r['chef']}",
                            style: GoogleFonts.outfit(
                              color: Colors.white.withOpacity(0.9),
                              fontSize: 13,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
            Padding(
              padding: const EdgeInsets.all(18),
              child: Row(
                children: [
                  _champStat(Icons.star_rounded, r['rating']!, "Rating",
                      AppColors.medinaGold),
                  _divider(),
                  _champStat(Icons.favorite_rounded, r['reviews']!, "Reviews",
                      AppColors.primary),
                  _divider(),
                  _champStat(Icons.schedule_rounded, r['time']!, "Time",
                      AppColors.secondary),
                  _divider(),
                  _champStat(Icons.local_fire_department_rounded,
                      "${r['kcal']}", "Kcal", AppColors.primary),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _divider() => Container(
        width: 1,
        height: 34,
        color: AppColors.border,
      );

  Widget _champStat(IconData icon, String value, String label, Color color) {
    return Expanded(
      child: Column(
        children: [
          Icon(icon, color: color, size: 19),
          const SizedBox(height: 5),
          Text(
            value,
            style: GoogleFonts.spaceGrotesk(
              fontSize: 14.5,
              fontWeight: FontWeight.bold,
              color: AppColors.textPrimary,
            ),
          ),
          const SizedBox(height: 1),
          Text(
            label,
            style: GoogleFonts.outfit(
              fontSize: 10.5,
              color: AppColors.textSecondary,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildRankRow(Map<String, String> r, int rank) {
    final medalColor = rank == 2
        ? const Color(0xFFB7B9C2)
        : rank == 3
            ? const Color(0xFFCD7F4F)
            : AppColors.textSecondary;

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
          onTap: () => _openRecipe(r['title']!),
          child: Padding(
            padding: const EdgeInsets.all(10),
            child: Row(
              children: [
                // Rank number
                SizedBox(
                  width: 30,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        rank <= 3
                            ? Icons.emoji_events_rounded
                            : Icons.tag_rounded,
                        color: medalColor,
                        size: rank <= 3 ? 22 : 16,
                      ),
                      const SizedBox(height: 2),
                      Text(
                        "$rank",
                        style: GoogleFonts.spaceGrotesk(
                          fontSize: 13,
                          fontWeight: FontWeight.bold,
                          color: medalColor,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 8),
                // Image
                Container(
                  width: 76,
                  height: 76,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(16),
                    image: DecorationImage(
                      image: AssetImage(r['image']!),
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
                const SizedBox(width: 14),
                // Details
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        r['title']!,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: GoogleFonts.playfairDisplay(
                          fontSize: 15.5,
                          fontWeight: FontWeight.bold,
                          color: AppColors.textPrimary,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        "by ${r['chef']}",
                        style: GoogleFonts.outfit(
                          fontSize: 12,
                          color: AppColors.textSecondary,
                        ),
                      ),
                      const SizedBox(height: 8),
                      FittedBox(
                        fit: BoxFit.scaleDown,
                        alignment: Alignment.centerLeft,
                        child: Row(
                          children: [
                            _miniStat(Icons.star_rounded, r['rating']!,
                                AppColors.medinaGold),
                            const SizedBox(width: 10),
                            _miniStat(Icons.favorite_rounded, r['reviews']!,
                                AppColors.primary),
                            const SizedBox(width: 10),
                            _miniStat(Icons.schedule_rounded, r['time']!,
                                AppColors.textSecondary),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 6),
                SoftTag(text: r['tag']!, color: AppColors.secondary, fontSize: 11),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _miniStat(IconData icon, String text, Color color) {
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
}
