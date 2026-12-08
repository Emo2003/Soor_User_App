import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:soor_app/features/booking/domain/repository/booking_repo.dart';

import '../../../../core/error/failure.dart';
import '../entities/rating/rating_entity.dart';

@injectable
class GetRatingUseCase {
  BookingRepo bookingRepo;

  GetRatingUseCase({required this.bookingRepo});

  Future<Either<Failure, RatingEntity>> call() async {
    return await bookingRepo.getRating();
  }
}
