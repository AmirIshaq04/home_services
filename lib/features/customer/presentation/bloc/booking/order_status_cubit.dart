import 'package:beatask_flutter/features/customer/presentation/bloc/booking/order_status_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class OrderStatusCubit extends Cubit<OrderStatusState> {
  OrderStatusCubit() : super(OrderStatusState(selectedTab: OrderTab.completed));

  void changeTab(OrderTab tab) {
    emit(state.copyWith(selectedTab: tab));
  }
}
