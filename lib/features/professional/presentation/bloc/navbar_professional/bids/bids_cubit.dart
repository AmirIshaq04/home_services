import 'package:beatask_flutter/features/professional/presentation/bloc/navbar_professional/bids/bids_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class BidsCubit extends Cubit<BidsState> {
  BidsCubit()
      : super(
          BidsState(type: SelectedQuoteTab.directRequests),
        );
  void selectButton(SelectedQuoteTab buttonType) {
    emit(
      state.copyWith(type: buttonType),
    );
  }
}
