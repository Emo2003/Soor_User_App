import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:soor_app/core/error/failure.dart';
import 'package:soor_app/features/booking/domain/entities/rating/rating_entity.dart';
import 'package:soor_app/features/booking/domain/repository/booking_repo.dart';

@injectable
class AddRatingUseCase {
  BookingRepo bookingRepo;

  AddRatingUseCase({required this.bookingRepo});

  Future<Either<Failure, RatingEntity>> call({
    required Map<String, int> ratings,
    required int bookingId,
  }) async {
    return await bookingRepo.addRating(ratings: ratings, bookingId: bookingId);
  }
}
