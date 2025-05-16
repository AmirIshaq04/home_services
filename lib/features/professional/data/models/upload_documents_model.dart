class UploadDocumentsModel {
  final String title;
  final String apiField;

  const UploadDocumentsModel(this.title, this.apiField);

  static List<UploadDocumentsModel> get all => const [
        UploadDocumentsModel("Govt. Issued ID", "govtId"),
        UploadDocumentsModel("Driving License", "drivingLicense"),
        UploadDocumentsModel("Passport", "passport"),
        UploadDocumentsModel("Birth Certificate", "birthCertificate"),
        UploadDocumentsModel("EIN Document", "einDocument"),
        UploadDocumentsModel("SSN Number", "ssnNumber"),
      ];
}
