import 'package:soor_app/features/booking/data/models/booking/BookingsModel.dart';
import 'package:soor_app/features/booking/data/models/rating/RatingModel.dart';

abstract class BookingDataSource {
  Future<BookingsModel> getAllBookings({required int page});

  Future<RatingModel> getRating();

  Future<RatingModel> addRating({
    required Map<String, int> ratings,
    required int bookingId,
  });
}
