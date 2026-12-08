import 'package:soor_app/features/orders/domain/entities/booking_entity.dart';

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

class BookingCreateLoading extends ServicesState {}

class BookingCreateSuccess extends ServicesState {
  final BookingEntity? bookingData;

  BookingCreateSuccess({required this.bookingData});
}

class BookingCreateFailure extends ServicesState {
  final String errorMessage;

  BookingCreateFailure({required this.errorMessage});
}
