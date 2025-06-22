import 'package:beatask_flutter/features/professional/data/models/home/get_services_model.dart';
import 'package:equatable/equatable.dart';

abstract class GetAllServicesState extends Equatable {
  @override
  List<Object?> get props => [];
}

class GetAllServicesInitial extends GetAllServicesState {}

class GetAllServicesLoaded extends GetAllServicesState {
  final List<Data> services;

  GetAllServicesLoaded({required this.services});
  @override
  List<Object?> get props => [services];
}

class GetAllServicesFailure extends GetAllServicesState {
  final String message;
  GetAllServicesFailure({required this.message});
  @override
  List<Object?> get props => [message];
}
