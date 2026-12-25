import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:soor_app/features/booking/domain/use_cases/add_rating_use_case.dart';
import 'package:soor_app/features/booking/domain/use_cases/booking_use_case.dart';
import 'package:soor_app/features/booking/domain/use_cases/get_rating_use_case.dart';
import 'package:soor_app/features/booking/presentation/view_model/booking_state.dart';
import 'package:soor_app/features/orders/data/models/booking_request_model.dart';
import 'package:soor_app/features/services/domain/use_cases/create_booking_use_case.dart';

@injectable
class BookingCubit extends Cubit<BookingState> {
  BookingUseCase bookingUseCase;
  AddRatingUseCase addRatingUseCase;
  GetRatingUseCase getRatingUseCase;
  CreateBookingUseCase createBookingUseCase;

  BookingCubit({
    required this.bookingUseCase,
    required this.addRatingUseCase,
    required this.getRatingUseCase,
    required this.createBookingUseCase,
  }) : super(BookingInitial());

  static BookingCubit get(BuildContext context) => BlocProvider.of(context);

  int page = 1;
  BookingRequestModel _bookingRequestModel = BookingRequestModel.empty();
  bool _isBookingSubmitting = false;

  BookingRequestModel get bookingRequestModel => _bookingRequestModel;

  void updateBookingData({
    String? serviceId,
    String? lat,
    String? long,
    String? areaName,
    String? buildingName,
    String? floor,
    String? addressDetails,
    String? city,
    String? region,
    String? street,
    String? startDatetime,
    String? durationHours,
    String? guardsCount,
    String? dressType,
    String? language,
    String? hasCoordinator,
    String? coordinatorName,
    String? coordinatorPhone,
    String? additionalNotes,
    String? paymentMethod,
  }) {
    _bookingRequestModel = _bookingRequestModel.copyWith(
      serviceId: serviceId,
      lat: lat,
      long: long,
      areaName: areaName,
      buildingName: buildingName,
      floor: floor,
      addressDetails: addressDetails,
      city: city,
      region: region,
      street: street,
      startDatetime: startDatetime,
      durationHours: durationHours,
      guardsCount: guardsCount,
      dressType: dressType,
      language: language,
      hasCoordinator: hasCoordinator,
      coordinatorName: coordinatorName,
      coordinatorPhone: coordinatorPhone,
      additionalNotes: additionalNotes,
      paymentMethod: paymentMethod,
    );
  }

  void startNewBooking({String? serviceId}) {
    _bookingRequestModel = BookingRequestModel.empty().copyWith(
      serviceId: serviceId,
      durationHours: '4',
      guardsCount: '2',
      dressType: 'Formal',
      language: 'ar',
      hasCoordinator: '1',
      coordinatorName: 'Ahmed',
      coordinatorPhone: '+966500000001',
      additionalNotes: 'Please arrive 10 minutes early',
      paymentMethod: 'online',
    );
  }

  void clearBookingData() {
    _bookingRequestModel = BookingRequestModel.empty();
  }

  Future<void> createBooking({BookingRequestModel? bookingRequestModel}) async {
    if (_isBookingSubmitting) return;

    _isBookingSubmitting = true;
    emit(BookingSubmissionLoading());

    try {
      final result = await createBookingUseCase.call(
        bookingRequestModel: bookingRequestModel ?? _bookingRequestModel,
      );
      result.fold(
        (failure) =>
            emit(BookingSubmissionFailure(errorMessage: failure.message)),
        (bookingData) {
          clearBookingData();
          emit(
            BookingSubmissionSuccess(
              bookingData: bookingData.bookingData?.booking,
            ),
          );
        },
      );
    } finally {
      _isBookingSubmitting = false;
    }
  }

  Future<void> getBookingDetails() async {
    emit(BookingLoading());
    final result = await bookingUseCase.call(page: page);
    result.fold(
      (failure) => emit(BookingFailure(errorMessage: failure.toString())),
      (bookingModel) => emit(BookingSuccess(bookings: bookingModel.data?.data)),
    );
  }

  Future<void> addRating({
    required Map<String, int> ratings,
    required int bookingId,
  }) async {
    emit(AddRatingLoading());
    final result = await addRatingUseCase.call(
      ratings: ratings,
      bookingId: bookingId,
    );
    result.fold(
      (failure) => emit(AddRatingFailure(errorMessage: failure.toString())),
      (ratingModel) =>
          emit(AddRatingSuccess(message: "Rating added successfully")),
    );
  }

  Future<void> getRating() async {
    emit(GetRatingLoading());
    final result = await getRatingUseCase.call();
    result.fold(
      (failure) => emit(GetRatingFailure(errorMessage: failure.toString())),
      (ratingModel) => emit(GetRatingSuccess(rating: ratingModel)),
    );
  }
}
