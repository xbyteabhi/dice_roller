import 'package:flutter/material.dart';

import '../../utils/app_colors.dart';

class DiceCard extends StatelessWidget {
  final int diceNumber;

  const DiceCard({super.key, required this.diceNumber});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: 360,
      padding: const EdgeInsets.all(30),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(32),
        border: Border.all(color: AppColors.border),
        boxShadow: const [
          BoxShadow(
            color: AppColors.shadow,
            blurRadius: 25,
            spreadRadius: 3,
            offset: Offset(0, 12),
          ),
        ],
      ),
      child: Center(
        child: AnimatedSwitcher(
          duration: Duration(milliseconds: 250),
          transitionBuilder: (child, animation) {
            return 
            // RotationTransition(
            //   turns: Tween(begin: -0.08, end: 0.0,).animate(animation),
            //   child:
               ScaleTransition(
                scale: Tween<double>(begin: 0.7, end: 1.0).animate(animation),
                child: FadeTransition(opacity: animation, child: child),
              // ),
            );
          },

          child: Image.asset(
            "assets/images/image$diceNumber.png",
            key: ValueKey(diceNumber),
            width: 220,
            height: 220,
          ),

          // child: const FlutterLogo(size: 150),

        ),
      ),
    );
  }
}
