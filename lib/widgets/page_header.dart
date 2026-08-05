import 'package:flutter/material.dart';

import '../utils/app_colors.dart';

class PageHeader extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;

  const PageHeader({
    super.key,
    required this.icon,
    required this.title,
    required this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        /// Icon
        Container(
          width: 56,
          height: 56,
          decoration: BoxDecoration(
            color: const Color.fromARGB(25, 107, 99, 255),
            borderRadius: BorderRadius.circular(16),
          ),
          child: Icon(icon, color: AppColors.primary, size: 30),
        ),

        const SizedBox(height: 20),

        /// Title
        Text(
          title,
          style: const TextStyle(
            fontSize: 32,
            fontWeight: FontWeight.bold,
            color: AppColors.text,
          ),
        ),

        const SizedBox(height: 8),

        /// Subtitle
        Text(
          subtitle,
          style: const TextStyle(
            fontSize: 16,
            color: AppColors.subtitle,
            height: 1.5,
          ),
        ),
      ],
    );
  }
}
