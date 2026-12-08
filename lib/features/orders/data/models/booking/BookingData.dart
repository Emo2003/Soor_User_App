import 'Booking.dart';
import 'PaymentGateway.dart';

import 'package:soor_app/features/orders/domain/entities/booking_data_entity.dart';

class BookingData extends BookingDataEntity {
  BookingData({super.booking, super.paymentGateway});

  BookingData.fromJson(dynamic json) {
    booking = json['booking'] != null
        ? Booking.fromJson(json['booking'])
        : null;
    paymentGateway = json['payment_gateway'] != null
        ? PaymentGateway.fromJson(json['payment_gateway'])
        : null;
  }
  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    if (booking != null) {
      map['booking'] = (booking as Booking).toJson();
    }
    if (paymentGateway != null) {
      map['payment_gateway'] = (paymentGateway as PaymentGateway).toJson();
    }
    return map;
  }
}
