import 'package:equatable/equatable.dart';

enum SelectedButton { about, reviews }

enum ProfileSetupOptions { cancel, edit }

enum SelectOption {
  messsage,
  bookNow,
}

class HomeCubitState extends Equatable {
  final SelectedButton type;
  final SelectOption? selectedType;
  final ProfileSetupOptions? profileSetupOptions;

  const HomeCubitState(
      {required this.type, this.selectedType, this.profileSetupOptions});
  HomeCubitState copyWith(
      {final SelectedButton? type,
      final SelectOption? selectedType,
      ProfileSetupOptions? profileSetupOptions}) {
    return HomeCubitState(
        type: type ?? this.type,
        profileSetupOptions: profileSetupOptions ?? this.profileSetupOptions,
        selectedType: selectedType ?? this.selectedType);
  }

  @override
  List<Object?> get props => [type, selectedType, profileSetupOptions];
}
