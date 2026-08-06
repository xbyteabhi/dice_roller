import 'dart:convert';

import 'package:dice_roller/models/roll_history.dart';
import 'package:shared_preferences/shared_preferences.dart';

class HistoryStorageService {
  static const String historyKey = 'roll_history';

  Future<void> saveHistory(List<RollHistory> history) async {
    final prefs = await SharedPreferences.getInstance();

    final jsonList = history.map((roll) => jsonEncode(roll.toJson())).toList();

    await prefs.setStringList(historyKey, jsonList);
  }

  Future<List<RollHistory>> loadHistory() async {
    final prefs = await SharedPreferences.getInstance();

    final jsonList = prefs.getStringList(historyKey);

    if (jsonList == null) return [];

    return jsonList
        .map((item) => RollHistory.fromJson(jsonDecode(item)))
        .toList();
  }

  Future<void> clearHistory() async {
    final prefs = await SharedPreferences.getInstance();

    await prefs.remove(historyKey);
  }
}
