import 'package:dartz/dartz.dart';
import 'package:soor_app/features/orders/data/models/booking_request_model.dart';
import 'package:soor_app/features/orders/domain/entities/booking_model_entity.dart';
import 'package:soor_app/features/services/domain/entities/services_entity.dart';

import '../../../../core/error/failure.dart';

abstract class ServicesRepo {
  Future<Either<Failure, ServicesEntity>> getAllServices({required num? page});

  Future<Either<Failure, BookingModelEntity>> booking({
    required BookingRequestModel bookingRequestModel,
  });
}
