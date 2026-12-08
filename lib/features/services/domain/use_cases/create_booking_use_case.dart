import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:soor_app/core/error/failure.dart';
import 'package:soor_app/features/orders/data/models/booking_request_model.dart';
import 'package:soor_app/features/orders/domain/entities/booking_model_entity.dart';
import 'package:soor_app/features/services/domain/repository/services_repo.dart';

@injectable
class CreateBookingUseCase {
  ServicesRepo servicesRepo;

  CreateBookingUseCase({required this.servicesRepo});

  Future<Either<Failure, BookingModelEntity>> call({
    required BookingRequestModel bookingRequestModel,
  }) async {
    return await servicesRepo.booking(bookingRequestModel: bookingRequestModel);
  }
}
