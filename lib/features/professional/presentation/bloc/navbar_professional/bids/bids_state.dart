import 'package:equatable/equatable.dart';

enum SelectedQuoteTab { directRequests, allJobPosts }

class BidsState extends Equatable {
  final SelectedQuoteTab type;

  const BidsState({
    required this.type,
  });
  BidsState copyWith({
    final SelectedQuoteTab? type,
  }) {
    return BidsState(
      type: type ?? this.type,
    );
  }

  @override
  List<Object?> get props => [type];
}
