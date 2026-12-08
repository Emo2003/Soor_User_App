import 'package:dartz/dartz.dart';
import 'package:soor_app/features/booking/domain/entities/booking/bookings_entity.dart';
import 'package:soor_app/features/booking/domain/entities/rating/rating_entity.dart';

import '../../../../core/error/failure.dart';

abstract class BookingRepo {
  Future<Either<Failure, BookingsEntity>> getBookingDetails({
    required int page,
  });

  Future<Either<Failure, RatingEntity>> addRating({
    required Map<String, int> ratings,
    required int bookingId,
  });

  Future<Either<Failure, RatingEntity>> getRating();
}
