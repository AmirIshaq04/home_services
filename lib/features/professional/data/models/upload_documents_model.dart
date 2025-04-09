class DocumentField {
  final String label;
  final String key;

  DocumentField(this.label, this.key);
}

class UploadDocumentsModel {
  final String title;
  final List<DocumentField> fields;

  UploadDocumentsModel(this.title, this.fields);
}
