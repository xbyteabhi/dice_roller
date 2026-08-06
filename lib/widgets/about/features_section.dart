import 'package:flutter/material.dart';

import '../../utils/app_colors.dart';
import 'feature_tile.dart';

class FeaturesSection extends StatelessWidget {
  const FeaturesSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(28),
        border: Border.all(color: AppColors.border),
        boxShadow: const [
          BoxShadow(
            color: AppColors.shadow,
            blurRadius: 20,
            spreadRadius: 2,
            offset: Offset(0, 10),
          ),
        ],
      ),
      child: const Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Features",
            style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
          ),

          SizedBox(height: 20),

          FeatureTile(
            icon: Icons.casino_rounded,
            title: "Random Dice Rolls",
            subtitle: "Fair and unpredictable outcomes.",
          ),

          Divider(),

          FeatureTile(
            icon: Icons.history_rounded,
            title: "Roll History",
            subtitle: "Review all previous dice rolls.",
          ),

          Divider(),

          FeatureTile(
            icon: Icons.animation_rounded,
            title: "Smooth Animations",
            subtitle: "Enjoy polished transitions while rolling.",
          ),

          Divider(),

          FeatureTile(
            icon: Icons.palette_outlined,
            title: "Modern UI",
            subtitle: "Minimal, clean and responsive design.",
          ),
        ],
      ),
    );
  }
}
