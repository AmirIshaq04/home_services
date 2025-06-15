class CapturePaymentModels {
  final String paymentIntentId;
  CapturePaymentModels({required this.paymentIntentId});

  toJson() => {
        "paymentIntentId": paymentIntentId,
      };
}
