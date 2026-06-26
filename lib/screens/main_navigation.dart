import 'package:flutter/material.dart';
import '../theme/colors.dart';
import 'dashboard_tab.dart';
import 'top_recipes_tab.dart';
import 'camera_scan_tab.dart';
import 'recipe_generator_tab.dart';
import 'profile_tab.dart';

class MainNavigation extends StatefulWidget {
  final String userName;

  const MainNavigation({super.key, required this.userName});

  @override
  State<MainNavigation> createState() => _MainNavigationState();
}

class _MainNavigationState extends State<MainNavigation> {
  int _currentIndex = 0;
  late List<Widget> _tabs;

  @override
  void initState() {
    super.initState();
    _tabs = [
      DashboardTab(userName: widget.userName),
      const TopRecipesTab(),
      const CameraScanTab(),
      const RecipeGeneratorTab(),
      ProfileTab(userName: widget.userName),
    ];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBody: true,
      body: IndexedStack(index: _currentIndex, children: _tabs),
      bottomNavigationBar: _buildFloatingBottomDock(),
    );
  }

  Widget _buildFloatingBottomDock() {
    return SafeArea(
      bottom: true,
      child: Container(
        height: 74,
        margin: const EdgeInsets.only(left: 16, right: 16, bottom: 12, top: 4),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(30),
          border: Border.all(color: AppColors.border, width: 1.4),
          boxShadow: AppColors.liftedShadow,
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 6),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _buildNavItem(0, Icons.dashboard_outlined,
                  Icons.dashboard_rounded, "Home"),
              _buildNavItem(1, Icons.emoji_events_outlined,
                  Icons.emoji_events_rounded, "Top"),
              _buildNavItem(2, Icons.camera_alt_outlined,
                  Icons.camera_alt_rounded, "Scan"),
              _buildNavItem(3, Icons.soup_kitchen_outlined,
                  Icons.soup_kitchen_rounded, "Pot"),
              _buildNavItem(4, Icons.person_outline_rounded,
                  Icons.person_rounded, "Profile"),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildNavItem(
      int index, IconData outlineIcon, IconData filledIcon, String label) {
    final isSelected = _currentIndex == index;

    return Expanded(
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: () => setState(() => _currentIndex = index),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Top floating indicator dot
            AnimatedContainer(
              duration: const Duration(milliseconds: 280),
              curve: Curves.easeOutCubic,
              height: 4,
              width: isSelected ? 22 : 0,
              margin: const EdgeInsets.only(bottom: 6),
              decoration: BoxDecoration(
                gradient: isSelected ? AppColors.primaryGradient : null,
                borderRadius: BorderRadius.circular(4),
              ),
            ),
            AnimatedContainer(
              duration: const Duration(milliseconds: 280),
              curve: Curves.easeOutCubic,
              padding: EdgeInsets.symmetric(
                  horizontal: isSelected ? 11 : 8, vertical: 8),
              decoration: BoxDecoration(
                gradient: isSelected ? AppColors.primaryGradient : null,
                borderRadius: BorderRadius.circular(18),
                boxShadow: isSelected
                    ? AppColors.glow(AppColors.primary, opacity: 0.34)
                    : null,
              ),
              child: FittedBox(
                fit: BoxFit.scaleDown,
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      isSelected ? filledIcon : outlineIcon,
                      color:
                          isSelected ? Colors.white : AppColors.textSecondary,
                      size: 22,
                    ),
                    AnimatedSize(
                      duration: const Duration(milliseconds: 280),
                      curve: Curves.easeOutCubic,
                      child: isSelected
                          ? Padding(
                              padding: const EdgeInsets.only(left: 7),
                              child: Text(
                                label,
                                style: const TextStyle(
                                  fontSize: 12.5,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.white,
                                  fontFamily: 'Outfit',
                                ),
                              ),
                            )
                          : const SizedBox.shrink(),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
