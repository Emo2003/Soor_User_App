import 'package:soor_app/features/orders/domain/entities/booking_entity.dart';

import 'pagination_entity.dart';

class BookingsDataEntity {
  List<BookingEntity>? data;
  PaginationEntity? pagination;

  BookingsDataEntity({this.data, this.pagination});
}
