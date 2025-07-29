class CreateJobsModel {
  final String categoryId;
  final String description;
  final String customerId;

  CreateJobsModel(
      {required this.categoryId,
      required this.description,
      required this.customerId});

  toJson() => {
        "categoryId": categoryId,
        "description": description,
        "customerId": customerId,
      };
}
