import 'package:injectable/injectable.dart';
import 'package:soor_app/core/network/network_services.dart';
import 'package:soor_app/features/booking/data/data_source/booking_data_source.dart';
import 'package:soor_app/features/booking/data/models/booking/BookingsModel.dart';
import 'package:soor_app/features/booking/data/models/rating/RatingModel.dart';

import '../../../../core/const/constant.dart';

@Injectable(as: BookingDataSource)
class BookingDataSourceImp implements BookingDataSource {
  NetworkService networkService;

  BookingDataSourceImp({required this.networkService});

  @override
  Future<BookingsModel> getAllBookings({required int page}) async {
    final response = await networkService.dio.get(
      "${Constant.booking}?page=$page",
    );
    return BookingsModel.fromJson(response.data);
  }

  @override
  Future<RatingModel> addRating({
    required Map<String, int> ratings,
    required int bookingId,
  }) async {
    final response = await networkService.dio.post(
      "${Constant.booking}/$bookingId/${Constant.addRating}",
      data: {'ratings': ratings},
    );

    return RatingModel.fromJson(response.data);
  }

  @override
  Future<RatingModel> getRating() async {
    final response = await networkService.dio.get(Constant.getRating);
    return RatingModel.fromJson(response.data);
  }
}
