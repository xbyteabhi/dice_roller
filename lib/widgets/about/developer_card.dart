import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../models/github_user.dart';
import '../../services/github_service.dart';
import '../../utils/app_colors.dart';

class DeveloperCard extends StatefulWidget {
  const DeveloperCard({super.key});

  @override
  State<DeveloperCard> createState() => _DeveloperCardState();
}

class _DeveloperCardState extends State<DeveloperCard> {
  late Future<GithubUser> githubUser;

  Future<void> openGithubProfile(String url) async {
    final uri = Uri.parse(url);

    if (!await launchUrl(uri, mode: LaunchMode.externalApplication)) {
      throw Exception("Could not launch $url");
    }
  }

  @override
  void initState() {
    super.initState();

    githubUser = GithubService().getProfile("xbyteabhi");
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<GithubUser>(
      future: githubUser,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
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
            child: const Center(child: CircularProgressIndicator()),
          );
        }

        if (snapshot.hasError) {
          return Center(child: Text("Unable to load developer profile"));
        }

        final user = snapshot.data!;

        return Material(
          color: Colors.transparent,
          child: InkWell(
            borderRadius: BorderRadius.circular(28),
            onTap: () => openGithubProfile(user.profileUrl),
            child: Container(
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
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CircleAvatar(
                        radius: 40,
                        backgroundImage: user.avatarUrl.isNotEmpty
                            ? NetworkImage(user.avatarUrl)
                            : null,
                        child: user.avatarUrl.isEmpty
                            ? const Icon(Icons.person)
                            : null,
                      ),

                      const Spacer(),
                      Icon(
                        Icons.open_in_new_rounded,
                        color: AppColors.subtitle,
                        size: 20,
                      ),
                    ],
                  ),

                  SizedBox(height: 16),

                  Text(
                    user.name,
                    style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                  ),

                  SizedBox(height: 2),

                  Text(
                    "@${user.login}",
                    style: const TextStyle(color: Colors.grey),
                  ),

                  SizedBox(height: 6),

                  // Text(
                  //   user.bio.isNotEmpty
                  //       ? user.bio
                  //       : "No Bio available to display",
                  //   style: TextStyle(color: AppColors.subtitle, fontSize: 16),
                  // ),

                  if (user.bio.isNotEmpty)
                    Padding(
                      padding: const EdgeInsets.only(top: 6),
                      child: Text(
                        user.bio,
                        style: const TextStyle(
                          color: AppColors.subtitle,
                          fontSize: 16,
                        ),
                      ),
                    ),

                      const SizedBox(height: 20),

                      /// Bottom Hint
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 14,
                          vertical: 8,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.grey.shade100,
                          borderRadius: BorderRadius.circular(30),
                        ),
                        child: const Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              Icons.touch_app_rounded,
                              size: 16,
                              color: AppColors.subtitle,
                            ),
                            SizedBox(width: 8),
                            Text(
                              "Tap to view GitHub Profile",
                              style: TextStyle(
                                color: AppColors.subtitle,
                                fontSize: 13,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ],
                        ),
                      ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
