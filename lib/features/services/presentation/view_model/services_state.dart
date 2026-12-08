
import '../../domain/entities/service_entity.dart';

sealed class ServicesState {}

class ServicesInitial extends ServicesState {}

class ServicesLoading extends ServicesState {}

class ServicesSuccess extends ServicesState {
  final List<ServiceEntity> services;

  ServicesSuccess({required this.services});
}

class ServicesFailure extends ServicesState {
  final String errorMessage;

  ServicesFailure({required this.errorMessage});
}
