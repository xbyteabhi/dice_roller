import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../models/roll_history.dart';
import '../utils/app_colors.dart';

class HistoryCard extends StatelessWidget {
  final RollHistory roll;

  const HistoryCard({super.key, required this.roll});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: AppColors.border),
        boxShadow: const [
          BoxShadow(
            color: AppColors.shadow,
            blurRadius: 18,
            offset: Offset(0, 8),
          ),
        ],
      ),

      child: Row(
        children: [
          Container(
            width: 70,
            height: 70,
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: AppColors.background,
              borderRadius: BorderRadius.circular(18),
            ),
            child: Image.asset("assets/images/image${roll.value}.png"),
          ),

          const SizedBox(width: 18),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Rolled a ${roll.value}",
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w700,
                    color: AppColors.text,
                  ),
                ),

                const SizedBox(height: 6),

                Row(
                  children: [
                    const Icon(
                      Icons.access_time_rounded,
                      size: 18,
                      color: AppColors.subtitle,
                    ),

                    const SizedBox(width: 6),

                    Text(
                      // "$day • $time",
                      // "${roll.rolledAt}",
                      // DateFormat.Hms().format(roll.rolledAt),
                      DateFormat.yMd().add_Hm().format(roll.rolledAt),
                      style: const TextStyle(
                        fontSize: 14,
                        color: AppColors.subtitle,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),

          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: const Color.fromARGB(25, 107, 99, 255),
              shape: BoxShape.circle,
            ),
            child: Center(
              child: Text(
                "${roll.value}",
                style: const TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: AppColors.primary,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
