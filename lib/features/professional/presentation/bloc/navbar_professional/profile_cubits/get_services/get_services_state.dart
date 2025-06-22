import 'package:beatask_flutter/features/professional/data/models/home/get_services_model.dart';
import 'package:equatable/equatable.dart';

abstract class GetServicesState extends Equatable {
  @override
  List<Object?> get props => [];
}

class GetServicesInitial extends GetServicesState {}

class GetServicesLoaded extends GetServicesState {
  final List<Data> services;

  GetServicesLoaded({required this.services});
  @override
  List<Object?> get props => [services];
}

class GetServicesFailure extends GetServicesState {
  final String message;
  GetServicesFailure({required this.message});
  @override
  List<Object?> get props => [message];
}
