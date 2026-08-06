import 'package:flutter/material.dart';

import '../../utils/app_colors.dart';

class SecondaryButton extends StatelessWidget {
  final VoidCallback onTap;

  const SecondaryButton({super.key, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 58,
      child: OutlinedButton.icon(
        onPressed: onTap,
        icon: const Icon(Icons.refresh),
        label: const Text("Reset", style: TextStyle(fontSize: 18)),
        style: OutlinedButton.styleFrom(
          foregroundColor: AppColors.primary,
          side: const BorderSide(color: AppColors.border),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(30),
          ),
        ),
      ),
    );
  }
}
