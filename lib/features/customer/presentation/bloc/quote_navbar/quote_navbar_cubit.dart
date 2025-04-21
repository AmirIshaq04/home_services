import 'package:beatask_flutter/features/customer/presentation/bloc/quote_navbar/quote_navbar_cubit_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class QuoteNavbarCubit extends Cubit<QuoteNavbarCubitState> {
  QuoteNavbarCubit()
      : super(QuoteNavbarCubitState(
            selectedIndex: 0,
            type: null,
            awaitingQuoteStatus: null,
            statusType: QuoteReceivedStatus.awaiting));

  void selectIndex(int index) {
    emit(state.copyWith(selectedIndex: index));
  }

  void selectType(QuoteAcceptedOptions type) {
    emit(
      state.copyWith(type: type),
    );
  }

  void selectStaus(QuoteReceivedStatus type) {
    emit(
      state.copyWith(statusType: type),
    );
  }

  void toggleExpansion() {
    emit(state.copyWith(isExpanded: !state.isExpanded));
  }

  void selectAwaitingStatusOption(AwaitingQuoteStatus option) {
    emit(
      state.copyWith(awaitingQuoteStatus: option),
    );
  }
}
