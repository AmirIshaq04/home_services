import 'package:equatable/equatable.dart';

enum ProfileInformationEdit { cancel, edit }

class ProfessionalProfileEditState extends Equatable {
  final ProfileInformationEdit? profileSetupOptions;

  const ProfessionalProfileEditState({this.profileSetupOptions});
  ProfessionalProfileEditState copyWith(
      {ProfileInformationEdit? profileSetupOptions}) {
    return ProfessionalProfileEditState(
      profileSetupOptions: profileSetupOptions ?? this.profileSetupOptions,
    );
  }

  @override
  List<Object?> get props => [profileSetupOptions];
}
