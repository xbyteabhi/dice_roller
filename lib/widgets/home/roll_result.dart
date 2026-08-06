import 'package:flutter/material.dart';

import '../../utils/app_colors.dart';

class RollResult extends StatelessWidget {
  final int number;

  const RollResult({super.key, required this.number});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const Text(
          "Your Roll",
          style: TextStyle(fontSize: 18, color: AppColors.subtitle),
        ),

        const SizedBox(height: 8),

        Text(
          "$number",
          style: const TextStyle(
            fontSize: 70,
            fontWeight: FontWeight.bold,
            color: AppColors.primary,
          ),
        ),
      ],
    );
  }
}
