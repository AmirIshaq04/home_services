import 'package:equatable/equatable.dart';

enum ProfileInformationEdit { cancel, edit }

enum EditingDocuments { cancel, upload }

class ProfessionalProfileEditState extends Equatable {
  final ProfileInformationEdit? profileSetupOptions;
  final EditingDocuments? editingDocuments;

  const ProfessionalProfileEditState(
      {this.profileSetupOptions, this.editingDocuments});
  ProfessionalProfileEditState copyWith(
      {ProfileInformationEdit? profileSetupOptions,
      EditingDocuments? editingDocuments}) {
    return ProfessionalProfileEditState(
      profileSetupOptions: profileSetupOptions ?? this.profileSetupOptions,
      editingDocuments: editingDocuments ?? this.editingDocuments,
    );
  }

  @override
  List<Object?> get props => [profileSetupOptions, editingDocuments];
}
