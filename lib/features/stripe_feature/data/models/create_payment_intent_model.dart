class CreatePaymentIntentModel {
  final String amount;
  final String userId;
  final String providerId;
  final String paymentMethodId;
  final String serviceId;
  CreatePaymentIntentModel({
    required this.amount,
    required this.paymentMethodId,
    required this.providerId,
    required this.userId,
    required this.serviceId,
  });

  toJson() => {
        "amount": amount,
        "userId": userId,
        "providerId": providerId,
        "paymentethodId": paymentMethodId,
        "serviceId": serviceId,
      };
}
