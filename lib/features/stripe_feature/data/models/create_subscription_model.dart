class CreateSubscriptionModel {
  final String userId;
  final String plan;
  final String paymentMethodId;
  CreateSubscriptionModel({
    required this.userId,
    required this.plan,
    required this.paymentMethodId,
  });

  toJson() => {
        "userId": userId,
        "plan": plan,
        "paymentMethodId": paymentMethodId,
      };
}
