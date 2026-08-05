import 'package:dice_roller/services/app_services.dart';
import 'package:dice_roller/widgets/empty_history.dart';
import 'package:flutter/material.dart';
import '../widgets/history_card.dart';
import '../widgets/app_header.dart';

class HistoryScreen extends StatefulWidget {
  final VoidCallback onNavigateHome;

  const HistoryScreen({super.key, required this.onNavigateHome});

  @override
  State<HistoryScreen> createState() => _HistoryScreenState();
}

class _HistoryScreenState extends State<HistoryScreen> {
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 10),
        child: Column(
          children: [
            const AppHeader(
              title: "Roll History",
              subtitle: "View all your previous dice rolls.",
            ),

            /// Search / Filter (Future)
            // SizedBox(height: 50),

            /// History List from [List<RollHistory>]
            Expanded(
              child: historyService.isEmpty
                  ? EmptyHistory(onRollDice: widget.onNavigateHome)
                  : ListView.builder(
                      itemCount: historyService.count,
                      itemBuilder: (context, index) {
                        return HistoryCard(roll: historyService.history[index]);
                      },
                    ),
            ),

            const SizedBox(height: 16),

            /// Clear Button
            SizedBox(
              width: double.infinity,
              height: 55,
              child: OutlinedButton.icon(
                onPressed: () {
                  setState(() {
                    historyService.clearHistory();
                  });
                },
                icon: const Icon(Icons.delete_outline),
                label: const Text("Clear History"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
