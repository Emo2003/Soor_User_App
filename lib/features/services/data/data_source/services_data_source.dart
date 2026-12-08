import 'package:soor_app/features/services/data/models/ServicesModel.dart';
import 'package:soor_app/features/orders/data/models/booking_request_model.dart';

import '../../../orders/data/models/booking/BookingModel.dart';

abstract class ServicesDataSource {
  Future<ServicesModel> getAllServices({required num? page});

  Future<BookingModel> booking({
    required BookingRequestModel bookingRequestModel,
  });
}
