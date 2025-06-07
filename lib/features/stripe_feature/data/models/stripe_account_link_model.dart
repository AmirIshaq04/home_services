class StripeAccountLinkModel {
  final String userId;
  StripeAccountLinkModel({
    required this.userId,
  });

  toJson() => {
        "userId": userId,
      };
}
