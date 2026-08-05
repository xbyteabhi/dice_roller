import 'dart:math';
import 'package:flutter/material.dart';
import '../widgets/app_header.dart';
import '../widgets/dice_card.dart';
import '../widgets/primary_button.dart';
import '../widgets/roll_result.dart';
import '../widgets/secondary_button.dart';
import '../services/app_services.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int currentIndex = 0;

  final Random random = Random();

  int diceNumber = 1;

  void rollDice() {
    setState(() {
      diceNumber = random.nextInt(6) + 1;
historyService.addRoll(diceNumber);
    });
  }

  void resetDice() {
    setState(() {
      diceNumber = 1;
    });
  }

  @override
  Widget build(BuildContext context) {
    return  SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 10),
          child: Column(
            children: [
             const AppHeader(
                title: "Dice Roller",
                subtitle: "Roll the dice and test your luck.",
              ),
 
            // PageHeader(
            //   icon: Icons.history_rounded,
            //   title: "Roll History",
            //   subtitle: "View all your previous dice rolls.",
            // ),

            // PageHeader(
            //   icon: Icons.info_outline_rounded,
            //   title: "About",
            //   subtitle: "Learn more about this application.",
            // ),

              const SizedBox(height: 30),

              Expanded(child: DiceCard(diceNumber: diceNumber)),

              const SizedBox(height: 30),

              RollResult(number: diceNumber),

              const SizedBox(height: 30),

              PrimaryButton(onTap: rollDice),

              const SizedBox(height: 15),

              SecondaryButton(onTap: resetDice),
              
            ],
          ),
        ),
      
    );
  }
}
