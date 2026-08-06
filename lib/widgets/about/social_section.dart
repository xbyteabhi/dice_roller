import 'package:dice_roller/utils/url_helper.dart';
import 'package:flutter/material.dart';

import '../../utils/app_colors.dart';
import 'social_tile.dart';

class SocialSection extends StatelessWidget {
  const SocialSection({super.key});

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
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "Links",
            style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
          ),

          const SizedBox(height: 20),

          SocialTile(
            icon: Icons.code,
            title: "GitHub",
            onTap: () async {
              await UrlHelper.openUrl("https://github.com/xbyteabhi");
            },
          ),

          const Divider(),

          SocialTile(
            icon: Icons.bug_report_outlined,
            title: "Report an Issue",
            onTap: () async {
              await UrlHelper.openUrl(
                "https://github.com/xbyteabhi/dice_roller/issues",
              );
            },
          ),

          const Divider(),

          SocialTile(
            icon: Icons.rocket_launch_rounded,
            title: "Releases",
            onTap: () async {
              await UrlHelper.openUrl(
                "https://github.com/xbyteabhi/dice_roller/releases",
              );
            },
          ),

          const Divider(),

          SocialTile(
            icon: Icons.description_outlined,
            title: "License",
            onTap: () async{
              await UrlHelper.openUrl("https://github.com/xbyteabhi/dice_roller/blob/main/LICENSE");
            },
          ),
        ],
      ),
    );
  }
}
