class InstantBookingModel {
  final String customerId;
  final String providerId;
  final String serviceId;
  final String type;
  final DateTime startDate;
  final DateTime endDate;
  final String amount;
  final String stripePaymentIntentId;

  InstantBookingModel(
      {required this.customerId,
      required this.providerId,
      required this.serviceId,
      required this.type,
      required this.startDate,
      required this.endDate,
      required this.amount,
      required this.stripePaymentIntentId});

  toJson() => {
        "customerId": customerId,
        "providerId": providerId,
        "serviceId": serviceId,
        "type": type,
        "startDate": startDate.toIso8601String(),
        "endDate": endDate.toIso8601String(),
        "amount": amount,
        "stripePaymentIntentId": stripePaymentIntentId,
      };
}
