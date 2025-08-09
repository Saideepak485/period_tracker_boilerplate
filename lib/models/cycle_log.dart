class CycleLog {
  final int? id;
  final DateTime startDate;
  final DateTime endDate;
  final String flowLevel;
  final String symptoms;
  final String mood;

  CycleLog({
    this.id,
    required this.startDate,
    required this.endDate,
    required this.flowLevel,
    required this.symptoms,
    required this.mood,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'startDate': startDate.toIso8601String(),
      'endDate': endDate.toIso8601String(),
      'flowLevel': flowLevel,
      'symptoms': symptoms,
      'mood': mood,
    };
  }
}