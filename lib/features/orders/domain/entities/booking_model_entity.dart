import 'booking_data_entity.dart';

class BookingModelEntity {
  bool? status;
  String? message;
  BookingDataEntity? bookingData;

  BookingModelEntity({this.status, this.message, this.bookingData});
}
