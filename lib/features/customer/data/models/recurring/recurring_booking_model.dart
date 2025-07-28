import 'package:beatask_flutter/features/customer/data/models/recurring/recurring_details_model.dart';

class RecurringBookingModel {
  final String customerId;
  final String providerId;
  final String serviceId;
  final String type;
  final DateTime startDate;
  final DateTime endDate;
  final String startTime;
  final String instructions;
  final String amount;
  final String stripePaymentIntentId;
  final RecurringDetailsModel? recurringDetails;
  final String summary;

  RecurringBookingModel({
    required this.customerId,
    required this.providerId,
    required this.serviceId,
    required this.type,
    required this.startTime,
    required this.instructions,
    required this.startDate,
    required this.endDate,
    required this.amount,
    required this.stripePaymentIntentId,
    this.recurringDetails,
    required this.summary,
  });

  factory RecurringBookingModel.fromJson(Map<String, dynamic> json) {
    return RecurringBookingModel(
      customerId: json['customerId'],
      providerId: json['providerId'],
      serviceId: json['serviceId'],
      type: json['type'],
      startTime: json['startTime'],
      instructions: json['instructions'],
      startDate: DateTime.parse(json['startDate']),
      endDate: DateTime.parse(json['endDate']),
      amount: json['amount'],
      stripePaymentIntentId: json['stripePaymentIntentId'],
      recurringDetails: json['recurringDetails'] != null
          ? RecurringDetailsModel.fromJson(json['recurringDetails'])
          : null,
      summary: json['summary'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "customerId": customerId,
      "providerId": providerId,
      "serviceId": serviceId,
      "type": type,
      "startDate": startDate.toIso8601String(),
      "endDate": endDate.toIso8601String(),
      "amount": amount,
      "startTime": startTime,
      "instructions": instructions,
      "stripePaymentIntentId": stripePaymentIntentId,
      "recurringDetails": recurringDetails?.toJson(),
      "summary": summary,
    };
  }
}
