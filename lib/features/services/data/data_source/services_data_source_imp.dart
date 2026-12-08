
import 'package:injectable/injectable.dart';
import 'package:soor_app/core/network/network_services.dart';
import 'package:soor_app/features/services/data/data_source/services_data_source.dart';
import 'package:soor_app/features/services/data/models/ServicesModel.dart';
import 'package:soor_app/features/orders/data/models/booking_request_model.dart';

import '../../../../core/const/constant.dart';
import '../../../orders/data/models/booking/BookingModel.dart';

@Injectable(as: ServicesDataSource)
class ServicesDataSourceImp implements ServicesDataSource {
  final NetworkService networkService;

  ServicesDataSourceImp({required this.networkService});

  @override
  Future<ServicesModel> getAllServices({required num? page}) async {
    final response = await networkService.dio.get(
      "${Constant.homeServices}?page=$page",
    );

    return ServicesModel.fromJson(response.data);
  }

  @override
  Future<BookingModel> booking({
    required BookingRequestModel bookingRequestModel,
  }) async {
    final response = await networkService.dio.post(
      Constant.booking,
      data: bookingRequestModel.toJson(),
    );

    return BookingModel.fromJson(response.data);
  }
}
