class RollHistory {
  final int value;
  final DateTime rolledAt;

  const RollHistory({required this.value, required this.rolledAt});

  Map<String, dynamic> toJson() {
    return {'value': value, 'rolledAt': rolledAt.toIso8601String()};
  }

  factory RollHistory.fromJson(Map<String, dynamic> json) {
    return RollHistory(
      value: json['value'],
      rolledAt: DateTime.parse(json['rolledAt']),
    );
  }
}
