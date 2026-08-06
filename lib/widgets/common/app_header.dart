import 'package:flutter/material.dart';

import '../../utils/app_colors.dart';

class AppHeader extends StatelessWidget {
  final String title;
  final String subtitle;
  const AppHeader({super.key, required this.title, required this.subtitle});

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        IconButton(onPressed: () {}, icon: const Icon(Icons.menu_rounded)),

        const Spacer(),

         Column(
          children: [
            Text(
              title,
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color: AppColors.text,
              ),
            ),

            SizedBox(height: 4),

            Text(
              subtitle,
              style: TextStyle(color: AppColors.subtitle, fontSize: 14),
            ),
          ],
        ),

        const Spacer(),

        IconButton(onPressed: () {}, icon: const Icon(Icons.settings_outlined)),
      ],
    );
  }
}
