import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../services/sound_service.dart';
import '../widgets/common/app_header.dart';
import '../widgets/home/dice_card.dart';
import '../widgets/common/primary_button.dart';
import '../widgets/home/roll_result.dart';
import '../widgets/common/secondary_button.dart';
import '../services/app_services.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int currentIndex = 0;
  bool isRolling = false;

  final Random random = Random();
  final soundService = SoundService();

  int diceNumber = 1;

  Future<void> rollDice() async {

await HapticFeedback.heavyImpact();
await soundService.playDiceRoll();

    setState(() {
      isRolling = true;
    });

    for (int i = 0; i < 5; i++) {
      setState(() {
        diceNumber = random.nextInt(6) + 1;
      });

      await Future.delayed(Duration(milliseconds: 80 + (i * 15)));
    }

    setState(() {
      diceNumber = random.nextInt(6) + 1;
      historyService.addRoll(diceNumber);
    });

    setState(() {
      isRolling = false;
    });
  }

  void resetDice() {
    setState(() {
      diceNumber = 1;
    });
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 10),
        child: Column(
          children: [
            const AppHeader(
              title: "Dice Roller",
              subtitle: "Roll the dice and test your luck.",
            ),

            const SizedBox(height: 20),

            Expanded(child: DiceCard(diceNumber: diceNumber)),

            const SizedBox(height: 20),

            RollResult(number: diceNumber),

            const SizedBox(height: 20),

            PrimaryButton(
              onPressed: isRolling ? null : rollDice,
              isLoading: isRolling,
              title: isRolling ? "Rolling..." : "Roll Dice",
            ),

            const SizedBox(height: 15),

            SecondaryButton(onTap: resetDice),
          ],
        ),
      ),
    );
  }
}
