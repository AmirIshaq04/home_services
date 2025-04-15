import 'package:equatable/equatable.dart';

enum SelectedButton { about, reviews }

enum SelectOption {
  messsage,
  bookNow,
}

class HomeCubitState extends Equatable {
  final SelectedButton type;
  final SelectOption? selectedType;

  const HomeCubitState({required this.type, this.selectedType});
  HomeCubitState copyWith(
      {final SelectedButton? type, final SelectOption? selectedType}) {
    return HomeCubitState(
        type: type ?? this.type,
        selectedType: selectedType ?? this.selectedType);
  }

  @override
  List<Object?> get props => [type, selectedType];
}
