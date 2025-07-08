class CreateJobsModel {
  final String categoryId;
  final String description;

  CreateJobsModel({required this.categoryId, required this.description});

  toJson() => {
        "categoryId": categoryId,
        "description": description,
      };
}
