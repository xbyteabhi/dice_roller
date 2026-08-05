import 'package:flutter/material.dart';

import '../widgets/about_app_card.dart';
import '../widgets/app_header.dart';
import '../widgets/developer_card.dart';
import '../widgets/features_section.dart';
import '../widgets/footer_section.dart';
import '../widgets/social_section.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: const [
            AppHeader(
              title: "About",
              subtitle: "Learn more about this application.",
            ),

            SizedBox(height: 30),

            AboutAppCard(),

            SizedBox(height: 30),

            FeaturesSection(),

            SizedBox(height: 30),

            DeveloperCard(),

            SizedBox(height: 30),

            SocialSection(),

            SizedBox(height: 30),

            FooterSection(),

            SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}
