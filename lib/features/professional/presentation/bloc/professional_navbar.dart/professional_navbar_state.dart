import 'package:equatable/equatable.dart';

class ProfessionalNavbarState extends Equatable {
  final int selectedIndex;
  const ProfessionalNavbarState({required this.selectedIndex});

  ProfessionalNavbarState copyWith({int? selectedIndex}) {
    return ProfessionalNavbarState(
        selectedIndex: selectedIndex ?? this.selectedIndex);
  }

  @override
  List<Object?> get props => [selectedIndex];
}
