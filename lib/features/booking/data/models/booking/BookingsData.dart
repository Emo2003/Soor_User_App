import 'Pagination.dart';

import 'package:soor_app/features/booking/domain/entities/booking/bookings_data_entity.dart';
import 'package:soor_app/features/orders/data/models/booking/Booking.dart';

class BookingsData extends BookingsDataEntity {
  BookingsData({super.data, super.pagination});

  BookingsData.fromJson(dynamic json) {
    data = (json['data'] as List?)
        ?.map(
          (item) => Booking.fromJson(Map<String, dynamic>.from(item as Map)),
        )
        .toList();
    pagination = json['pagination'] != null
        ? Pagination.fromJson(json['pagination'])
        : null;
  }
  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['data'] = data
        ?.map((booking) => (booking as Booking).toJson())
        .toList();
    if (pagination != null) {
      map['pagination'] = (pagination as Pagination).toJson();
    }
    return map;
  }
}
