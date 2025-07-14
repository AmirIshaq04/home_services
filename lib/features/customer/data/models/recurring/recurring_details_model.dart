class RecurringDetailsModel {
  final String frequency;
  final int occurances;
  final List<String> days;

  RecurringDetailsModel({
    required this.frequency,
    required this.occurances,
    required this.days,
  });

  factory RecurringDetailsModel.fromJson(Map<String, dynamic> json) {
    return RecurringDetailsModel(
      frequency: json['frequency'],
      occurances: json['occurrences'],
      days: List<String>.from(json['days']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'frequency': frequency,
      'occurrences': occurances,
      'days': days,
    };
  }
}
