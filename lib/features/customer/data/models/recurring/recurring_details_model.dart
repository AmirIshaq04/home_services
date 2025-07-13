class RecurringDetailsModel {
  final String frequency;
  final String occurances;

  RecurringDetailsModel({required this.frequency, required this.occurances});

  factory RecurringDetailsModel.fromJson(Map<String, dynamic> json) {
    return RecurringDetailsModel(
      frequency: json['frequency'],
      occurances: json['occurances'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'frequency': frequency,
      'occurances': occurances,
    };
  }
}
