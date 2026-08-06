import 'package:flutter/material.dart';

import '../../utils/app_colors.dart';

class FeatureTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final String? subtitle;

  const FeatureTile({
    super.key,
    required this.icon,
    required this.title,
    this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 14),
      child: Row(
        children: [
          Container(
            width: 46,
            height: 46,
            decoration: BoxDecoration(
              color: const Color.fromARGB(20, 107, 99, 255),
              borderRadius: BorderRadius.circular(14),
            ),
            child: Icon(icon, color: AppColors.primary),
          ),

          const SizedBox(width: 18),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.w600,
                    color: AppColors.text,
                  ),
                ),

                if (subtitle != null) ...[
                  const SizedBox(height: 4),
                  Text(
                    subtitle!,
                    style: const TextStyle(
                      color: AppColors.subtitle,
                      fontSize: 14,
                    ),
                  ),
                ],
              ],
            ),
          ),

          const Icon(Icons.check_circle_rounded, color: Colors.green),
        ],
      ),
    );
  }
}
