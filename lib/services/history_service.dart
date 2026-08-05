import '../models/roll_history.dart';

class HistoryService {
  final List<RollHistory> _history = [];

  List<RollHistory> get history => List.unmodifiable(_history);

  void addRoll(int value) {
    _history.insert(0, RollHistory(value: value, rolledAt: DateTime.now()));
  }

  void clearHistory() {
    _history.clear();
  }

  bool get isEmpty => _history.isEmpty;

  int get count => _history.length;
}
