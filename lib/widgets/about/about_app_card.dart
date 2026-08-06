import 'package:dice_roller/widgets/about/version_text.dart';
import 'package:flutter/material.dart';

import '../../utils/app_colors.dart';

class AboutAppCard extends StatefulWidget {
  const AboutAppCard({super.key});

  @override
  State<AboutAppCard> createState() => _AboutAppCardState();
}

class _AboutAppCardState extends State<AboutAppCard> {

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(28),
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
      child: Column(
        children: [
          Container(
            width: 90,
            height: 90,
            decoration: BoxDecoration(
              color: const Color.fromARGB(20, 107, 99, 255),
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.casino_rounded,
              size: 52,
              color: AppColors.primary,
            ),
          ),

          const SizedBox(height: 20),

          const Text(
            "Dice Roller",
            style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
          ),

          const SizedBox(height: 6),

          VersionText(),

          const SizedBox(height: 20),

          const Text(
            "A modern, minimal and beautifully designed dice rolling application built with Flutter. Roll the dice, track your history, and enjoy a clean user experience.",
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 16,
              color: AppColors.subtitle,
              height: 1.6,
            ),
          ),
        ],
      ),
    );
  }
}
