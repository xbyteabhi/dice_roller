import 'package:flutter/material.dart';

import '../../utils/app_colors.dart';

class SocialTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final VoidCallback onTap;

  const SocialTile({
    super.key,
    required this.icon,
    required this.title,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: ListTile(
        contentPadding: EdgeInsets.zero,
      
        leading: Container(
          width: 46,
          height: 46,
          decoration: BoxDecoration(
            color: const Color.fromARGB(20, 107, 99, 255),
            borderRadius: BorderRadius.circular(14),
          ),
          child: Icon(icon, color: AppColors.primary),
        ),
      
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.w600)),
      
        trailing: const Icon(Icons.open_in_new_outlined, size: 18),
      
        onTap: onTap,
      ),
    );
  }
}
