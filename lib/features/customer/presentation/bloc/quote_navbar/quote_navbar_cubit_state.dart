import 'package:equatable/equatable.dart';

enum QuoteAcceptedOptions { refuse, complete }

enum QuoteReceivedStatus { awaiting, accepted }

enum AwaitingQuoteStatus { reject, accept }

class QuoteNavbarCubitState extends Equatable {
  final int selectedIndex;
  final bool isExpanded;
  final QuoteAcceptedOptions? type;
  final QuoteReceivedStatus? statusType;
  final AwaitingQuoteStatus? awaitingQuoteStatus;
  const QuoteNavbarCubitState(
      {required this.selectedIndex,
      required this.type,
      this.awaitingQuoteStatus,
      this.isExpanded = false,
      required this.statusType});

  QuoteNavbarCubitState copyWith(
      {int? selectedIndex,
      bool? isExpanded,
      AwaitingQuoteStatus? awaitingQuoteStatus,
      QuoteAcceptedOptions? type,
      QuoteReceivedStatus? statusType}) {
    return QuoteNavbarCubitState(
        type: type ?? this.type,
        isExpanded: isExpanded ?? this.isExpanded,
        awaitingQuoteStatus: awaitingQuoteStatus ?? this.awaitingQuoteStatus,
        statusType: statusType ?? this.statusType,
        selectedIndex: selectedIndex ?? this.selectedIndex);
  }

  @override
  List<Object?> get props =>
      [selectedIndex, type, statusType, isExpanded, awaitingQuoteStatus];
}
