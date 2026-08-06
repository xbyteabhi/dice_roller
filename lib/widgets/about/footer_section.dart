import 'package:dice_roller/widgets/about/version_text.dart';
import 'package:flutter/material.dart';

import '../../utils/app_colors.dart';

class FooterSection extends StatelessWidget {
  const FooterSection({super.key});

  @override
  Widget build(BuildContext context) {
    return const Column(
      children: [
        Divider(),

        SizedBox(height: 20),

        Text(
          "Made with ❤️ using Flutter",
          style: TextStyle(fontSize: 15, color: AppColors.subtitle),
        ),

        SizedBox(height: 8),
        VersionText(),
      ],
    );
  }
}
