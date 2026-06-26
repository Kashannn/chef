import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme/colors.dart';
import '../widgets/botanical_background.dart';
import '../widgets/custom_painters.dart';
import '../widgets/ui_components.dart';

class ProfileTab extends StatefulWidget {
  final String userName;

  const ProfileTab({super.key, required this.userName});

  @override
  State<ProfileTab> createState() => _ProfileTabState();
}

class _ProfileTabState extends State<ProfileTab> {
  bool _aiSuggestions = true;
  bool _pantryAlerts = true;
  bool _darkModeSim = false;

  final List<double> _weeklyCookingMins = [
    35.0,
    15.0,
    50.0,
    20.0,
    80.0,
    45.0,
    110.0
  ];

  @override
  Widget build(BuildContext context) {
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
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "Chef Profile",
                      style: GoogleFonts.playfairDisplay(
                        fontSize: 27,
                        fontWeight: FontWeight.bold,
                        color: AppColors.textPrimary,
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
                      child: const Icon(Icons.settings_outlined,
                          color: AppColors.textPrimary, size: 21),
                    ),
                  ],
                ),
                const SizedBox(height: 22),
                _buildProfileInfoCard(),
                const SizedBox(height: 22),
                _buildAchievements(),
                const SizedBox(height: 24),
                _buildWeeklyTrendsCard(),
                const SizedBox(height: 24),
                const SectionHeading(title: "Preferences", fontSize: 20),
                const SizedBox(height: 14),
                _buildPreferencesCard(),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildProfileInfoCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        gradient: AppColors.cardSheen,
        borderRadius: BorderRadius.circular(26),
        border: Border.all(color: AppColors.border, width: 1.4),
        boxShadow: AppColors.liftedShadow,
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(3.5),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: AppColors.primaryGradient,
              boxShadow: AppColors.glow(AppColors.primary, opacity: 0.3),
            ),
            child: CircleAvatar(
              radius: 38,
              backgroundColor: Colors.white,
              child: Text(
                widget.userName.isNotEmpty
                    ? widget.userName[0].toUpperCase()
                    : 'C',
                style: GoogleFonts.playfairDisplay(
                  fontSize: 34,
                  fontWeight: FontWeight.bold,
                  color: AppColors.primary,
                ),
              ),
            ),
          ),
          const SizedBox(width: 18),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  widget.userName,
                  style: GoogleFonts.playfairDisplay(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: AppColors.textPrimary,
                  ),
                ),
                const SizedBox(height: 6),
                Container(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 10, vertical: 5),
                  decoration: BoxDecoration(
                    gradient: AppColors.goldGradient,
                    borderRadius: BorderRadius.circular(10),
                    boxShadow:
                        AppColors.glow(AppColors.medinaGold, opacity: 0.3),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(Icons.workspace_premium_rounded,
                          size: 13, color: Colors.white),
                      const SizedBox(width: 4),
                      Text(
                        "CULINARY ARTIST",
                        style: GoogleFonts.spaceGrotesk(
                          color: Colors.white,
                          fontSize: 10,
                          fontWeight: FontWeight.bold,
                          letterSpacing: 0.8,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  "Member since June 2026",
                  style: GoogleFonts.outfit(
                    fontSize: 12,
                    color: AppColors.textSecondary,
                  ),
                ),
              ],
            ),
          ),
          const Icon(Icons.edit_rounded,
              color: AppColors.textSecondary, size: 20),
        ],
      ),
    );
  }

  Widget _buildAchievements() {
    final items = [
      {'emoji': '🔥', 'label': '6 Streak', 'color': AppColors.primary},
      {'emoji': '👨‍🍳', 'label': '24 Cooked', 'color': AppColors.secondary},
      {'emoji': '🏆', 'label': 'Level 7', 'color': AppColors.medinaGold},
    ];
    return Row(
      children: List.generate(items.length, (i) {
        final it = items[i];
        return Expanded(
          child: Container(
            margin: EdgeInsets.only(right: i < items.length - 1 ? 12 : 0),
            padding: const EdgeInsets.symmetric(vertical: 16),
            decoration: BoxDecoration(
              gradient: AppColors.cardSheen,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: AppColors.border, width: 1.3),
              boxShadow: AppColors.softShadow,
            ),
            child: Column(
              children: [
                Container(
                  width: 44,
                  height: 44,
                  decoration: BoxDecoration(
                    color: (it['color'] as Color).withOpacity(0.10),
                    shape: BoxShape.circle,
                  ),
                  alignment: Alignment.center,
                  child: Text(it['emoji'] as String,
                      style: const TextStyle(fontSize: 21)),
                ),
                const SizedBox(height: 9),
                Text(
                  it['label'] as String,
                  style: GoogleFonts.outfit(
                    fontSize: 12.5,
                    fontWeight: FontWeight.bold,
                    color: AppColors.textPrimary,
                  ),
                ),
              ],
            ),
          ),
        );
      }),
    );
  }

  Widget _buildWeeklyTrendsCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(22),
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
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Weekly Cooking Trends",
                    style: GoogleFonts.playfairDisplay(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: AppColors.textPrimary,
                    ),
                  ),
                  const SizedBox(height: 3),
                  Text(
                    "355 minutes active this week",
                    style: GoogleFonts.outfit(
                      fontSize: 12.5,
                      color: AppColors.textSecondary,
                    ),
                  ),
                ],
              ),
              const SoftTag(
                text: "+18%",
                color: AppColors.secondary,
                icon: Icons.trending_up_rounded,
                fontSize: 12,
              ),
            ],
          ),
          const SizedBox(height: 22),
          SizedBox(
            height: 100,
            width: double.infinity,
            child: CustomPaint(
              painter: MiniSparklinePainter(
                dataPoints: _weeklyCookingMins,
                lineColor: AppColors.primary,
                showFill: true,
              ),
            ),
          ),
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: ['M', 'T', 'W', 'T', 'F', 'S', 'S'].map((day) {
              return Text(
                day,
                style: GoogleFonts.spaceGrotesk(
                  fontSize: 11,
                  fontWeight: FontWeight.bold,
                  color: AppColors.textSecondary,
                ),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }

  Widget _buildPreferencesCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 6),
      decoration: BoxDecoration(
        gradient: AppColors.cardSheen,
        borderRadius: BorderRadius.circular(26),
        border: Border.all(color: AppColors.border, width: 1.4),
        boxShadow: AppColors.softShadow,
      ),
      child: Column(
        children: [
          _buildSettingsSwitchRow(
            Icons.auto_awesome_rounded,
            "AI Recipe Suggestions",
            "Smart recommendations from your inventory",
            _aiSuggestions,
            (val) => setState(() => _aiSuggestions = val),
          ),
          const Divider(color: AppColors.border, height: 1),
          _buildSettingsSwitchRow(
            Icons.notifications_active_outlined,
            "Smart Pantry Alerts",
            "Reminders for ingredients nearing expiry",
            _pantryAlerts,
            (val) => setState(() => _pantryAlerts = val),
          ),
          const Divider(color: AppColors.border, height: 1),
          _buildSettingsSwitchRow(
            Icons.dark_mode_outlined,
            "Simulated Dark Mode",
            "High-contrast warm espresso theme",
            _darkModeSim,
            (val) => setState(() => _darkModeSim = val),
          ),
        ],
      ),
    );
  }

  Widget _buildSettingsSwitchRow(
    IconData icon,
    String title,
    String description,
    bool val,
    ValueChanged<bool> onChanged,
  ) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12.0, horizontal: 4.0),
      child: Row(
        children: [
          Container(
            width: 42,
            height: 42,
            decoration: BoxDecoration(
              color: AppColors.primary.withOpacity(0.08),
              borderRadius: BorderRadius.circular(13),
            ),
            child: Icon(icon, color: AppColors.primary, size: 21),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: GoogleFonts.outfit(
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                    color: AppColors.textPrimary,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  description,
                  style: GoogleFonts.outfit(
                    fontSize: 12,
                    color: AppColors.textSecondary,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 12),
          Switch(
            value: val,
            onChanged: onChanged,
            activeColor: Colors.white,
            activeTrackColor: AppColors.primary,
            inactiveThumbColor: Colors.white,
            inactiveTrackColor: AppColors.border,
          ),
        ],
      ),
    );
  }
}
