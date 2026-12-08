import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:soor_app/features/booking/domain/use_cases/add_rating_use_case.dart';
import 'package:soor_app/features/booking/domain/use_cases/booking_use_case.dart';
import 'package:soor_app/features/booking/domain/use_cases/get_rating_use_case.dart';
import 'package:soor_app/features/booking/presentation/view_model/booking_state.dart';

@injectable
class BookingCubit extends Cubit<BookingState> {
  BookingUseCase bookingUseCase;
  AddRatingUseCase addRatingUseCase;
  GetRatingUseCase getRatingUseCase;

  BookingCubit({
    required this.bookingUseCase,
    required this.addRatingUseCase,
    required this.getRatingUseCase,
  }) : super(BookingInitial());

  static BookingCubit get(BuildContext context) => BlocProvider.of(context);

  int page = 1;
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
