import 'package:equatable/equatable.dart';

class NavBarCubitState extends Equatable {
  final int selectedIndex;
  const NavBarCubitState({required this.selectedIndex});

  NavBarCubitState copyWith({int? selectedIndex}) {
    return NavBarCubitState(selectedIndex: selectedIndex ?? this.selectedIndex);
  }

  @override
  List<Object?> get props => [selectedIndex];
}
