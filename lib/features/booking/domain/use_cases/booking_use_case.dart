import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:soor_app/features/booking/domain/repository/booking_repo.dart';

import '../../../../core/error/failure.dart';
import '../entities/booking/bookings_entity.dart';

@injectable
class BookingUseCase {
  BookingRepo bookingRepo;

  BookingUseCase({required this.bookingRepo});

  Future<Either<Failure, BookingsEntity>> call({
    required int page,
  }) async {
    return await bookingRepo.getBookingDetails(page: page);
  }
}
