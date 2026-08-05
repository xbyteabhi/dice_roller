import 'package:flutter/material.dart';

import '../utils/app_colors.dart';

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
          duration: const Duration(milliseconds: 350),
          transitionBuilder: (child, animation) {
            return ScaleTransition(
              scale: animation,
              child: FadeTransition(opacity: animation, child: child),
            );
          },

          child: Image.asset(
            "assets/images/image$diceNumber.png",
            key: ValueKey(diceNumber),
            width: 220,
            height: 220,
          ),

          // child: const FlutterLogo(size: 150),

          // child: Image(
          //   image: const AssetImage('assets/images/image1.png'),
          //   errorBuilder: (context, error, stackTrace) {
          //     debugPrint('ERROR: $error');
          //     return Text(error.toString());
          //   },
          // ),

// child: Column(
//             mainAxisAlignment: MainAxisAlignment.center,
//             children: [
//               Text(
//                 "diceNumber = $diceNumber",
//                 style: const TextStyle(fontSize: 24),
//               ),
//               const SizedBox(height: 20),
//               Image.asset(
//                 "assets/images/image$diceNumber.png",
//                 errorBuilder: (context, error, stackTrace) {
//                   return Text(error.toString());
//                 },
//               ),
//             ],
//           )

        ),
      ),
    );
  }
}
