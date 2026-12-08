import 'package:bloc/bloc.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:soor_app/features/home/domain/use_cases/services_use_case.dart';
import 'package:soor_app/features/orders/data/models/booking_request_model.dart';
import 'package:soor_app/features/services/domain/use_cases/create_booking_use_case.dart';
import 'package:soor_app/features/services/presentation/view_model/services_state.dart';

@injectable
class ServicesCubit extends Cubit<ServicesState> {
  ServicesUseCase servicesUseCase;
  CreateBookingUseCase createBookingUseCase;

  ServicesCubit({
    required this.servicesUseCase,
    required this.createBookingUseCase,
  }) : super(ServicesInitial());

  static ServicesCubit get(BuildContext context) => BlocProvider.of(context);

  num? page = 5;

  Future<void> getAllServices() async {
    emit(ServicesLoading());
    final result = await servicesUseCase.call(page: page);
    result.fold(
      (failure) => emit(ServicesFailure(errorMessage: failure.message)),
      (services) => emit(ServicesSuccess(services: services.data!)),
    );
  }

  Future<void> createBooking({
    required BookingRequestModel bookingRequestModel,
  }) async {
    emit(BookingCreateLoading());
    final result = await createBookingUseCase.call(
      bookingRequestModel: bookingRequestModel,
    );
    result.fold(
      (failure) => emit(BookingCreateFailure(errorMessage: failure.message)),
      (bookingData) => emit(
        BookingCreateSuccess(bookingData: bookingData.bookingData?.booking!),
      ),
    );
  }
}
