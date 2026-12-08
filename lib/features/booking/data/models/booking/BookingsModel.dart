import 'BookingsData.dart';

import 'package:soor_app/features/booking/domain/entities/booking/bookings_entity.dart';

class BookingsModel extends BookingsEntity {
  BookingsModel({super.status, super.message, super.data});

  BookingsModel.fromJson(dynamic json) {
    status = json['status'];
    message = json['message'];
    data = json['data'] != null ? BookingsData.fromJson(json['data']) : null;
  }
  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['status'] = status;
    map['message'] = message;
    if (data != null) {
      map['data'] = (data as BookingsData).toJson();
    }
    return map;
  }
}
