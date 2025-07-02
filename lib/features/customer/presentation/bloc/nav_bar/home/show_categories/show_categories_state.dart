import 'package:beatask_flutter/features/customer/data/models/show_categories_model.dart';
import 'package:equatable/equatable.dart';

abstract class ShowCategoriesState extends Equatable {
  @override
  List<Object?> get props => [];
}

class ShowCategoriesInitial extends ShowCategoriesState {}
class ShowCategoriesLoading extends ShowCategoriesState {}

class ShowCategoriesLoaded extends ShowCategoriesState {
  final List<Data> categories;

  ShowCategoriesLoaded({required this.categories});
  @override
  List<Object?> get props => [categories];
}

class ShowCategoriesFailure extends ShowCategoriesState {
  final String message;
  ShowCategoriesFailure({required this.message});
  @override
  List<Object?> get props => [message];
}
