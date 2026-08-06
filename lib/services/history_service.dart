

import '../models/roll_history.dart';
import '../services/history_storage_service.dart';

class HistoryService {
  final List<RollHistory> _history = [];

  final HistoryStorageService _storageService = HistoryStorageService();

  List<RollHistory> get history => List.unmodifiable(_history);

  void addRoll(int value)  {
    _history.insert(0, RollHistory(value: value, rolledAt: DateTime.now()));

     _storageService.saveHistory(_history);
  }

void clearHistory()  {
    _history.clear();

     _storageService.clearHistory();
  }

  Future<void> loadHistory() async {
    final loadedHistory = await _storageService.loadHistory();

    _history
      ..clear()
      ..addAll(loadedHistory);

/// The above  syntax is written using cascade operator, it can also be written like this as below, both means same 
/// 
  // _history.clear();
  //   _history.addAll(loadedHistory);
  }

  bool get isEmpty => _history.isEmpty;

  int get count => _history.length;
}
