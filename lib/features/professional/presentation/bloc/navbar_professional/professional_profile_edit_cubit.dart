import 'package:beatask_flutter/features/customer/presentation/bloc/nav_bar/home/home_cubit_state.dart';
import 'package:beatask_flutter/features/professional/presentation/bloc/navbar_professional/professional_profile_edit_state.dart';
import 'package:beatask_flutter/features/professional/presentation/pages/professional_navbar_screens/professional_profile/professional_profile.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ProfessionalProfileEditCubit extends Cubit<ProfessionalProfileEditState> {
  ProfessionalProfileEditCubit()
      : super(
          ProfessionalProfileEditState(
            profileSetupOptions: null,
            editingDocuments: null,
          ),
        );

  void clearProfileSetupOption() {
    emit(state.copyWith(profileSetupOptions: null));
  }

  void profileSetupOption(ProfileInformationEdit option) {
    emit(state.copyWith(profileSetupOptions: option));
  }

  void clearDocumentsUploadingSetupOption() {
    emit(state.copyWith(editingDocuments: null));
  }

  void editDocuments(EditingDocuments option) {
    emit(state.copyWith(editingDocuments: option));
  }
}
