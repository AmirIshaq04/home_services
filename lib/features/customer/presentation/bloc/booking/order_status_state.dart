import 'package:equatable/equatable.dart';

enum OrderTab { completed, awaiting, unsuccessful }

class OrderStatusState extends Equatable {
  final OrderTab selectedTab;
  
  const OrderStatusState({required this.selectedTab});
  OrderStatusState copyWith({final OrderTab? selectedTab}) {
    return OrderStatusState(selectedTab: selectedTab ?? this.selectedTab);
  }

  @override
  List<Object?> get props => [selectedTab];
}
