import 'package:soor_app/features/orders/domain/entities/booking_entity.dart';
import 'package:soor_app/features/booking/domain/entities/rating/rating_entity.dart';

sealed class BookingState {}

class BookingInitial extends BookingState {}

class BookingLoading extends BookingState {}

class BookingSuccess extends BookingState {
  final List<BookingEntity>? bookings;

  BookingSuccess({required this.bookings});
}

class BookingFailure extends BookingState {
  final String errorMessage;

  BookingFailure({required this.errorMessage});
}

class BookingSubmissionLoading extends BookingState {}

class BookingSubmissionSuccess extends BookingState {
  final BookingEntity? bookingData;

  BookingSubmissionSuccess({required this.bookingData});
}

class BookingSubmissionFailure extends BookingState {
  final String errorMessage;

  BookingSubmissionFailure({required this.errorMessage});
}

class AddRatingLoading extends BookingState {}

class AddRatingSuccess extends BookingState {
  final String message;

  AddRatingSuccess({required this.message});
}

class AddRatingFailure extends BookingState {
  final String errorMessage;

  AddRatingFailure({required this.errorMessage});
}

class GetRatingLoading extends BookingState {}

class GetRatingSuccess extends BookingState {
  final RatingEntity rating;

  GetRatingSuccess({required this.rating});
}

class GetRatingFailure extends BookingState {
  final String errorMessage;

  GetRatingFailure({required this.errorMessage});
}
