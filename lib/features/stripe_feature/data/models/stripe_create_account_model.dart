class StripeCreateAccountModel {
  final String userId;
  final String? accountId;

  StripeCreateAccountModel({
    required this.userId,
    this.accountId,
  });

  factory StripeCreateAccountModel.fromJson(Map<String, dynamic> json) {
    return StripeCreateAccountModel(
      userId:
          '',
      accountId: json['accountId'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'userId': userId,
    };
  }
}
