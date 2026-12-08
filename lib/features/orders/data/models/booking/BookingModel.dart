import 'BookingData.dart';

import 'package:soor_app/features/orders/domain/entities/booking_model_entity.dart';

class BookingModel extends BookingModelEntity {
  BookingModel({super.status, super.message, super.bookingData});

  BookingModel.fromJson(dynamic json) {
    status = json['status'];
    message = json['message'];
    bookingData = json['booking_data'] != null
        ? BookingData.fromJson(json['booking_data'])
        : null;
  }
  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['status'] = status;
    map['message'] = message;
    if (bookingData != null) {
      map['booking_data'] = (bookingData as BookingData).toJson();
    }
    return map;
  }
}
