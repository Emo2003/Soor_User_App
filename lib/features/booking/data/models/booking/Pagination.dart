import 'package:soor_app/features/booking/domain/entities/booking/pagination_entity.dart';

class Pagination extends PaginationEntity {
  Pagination({
    super.currentPage,
    super.lastPage,
    super.perPage,
    super.total,
    super.from,
    super.to,
  });

  Pagination.fromJson(dynamic json) {
    currentPage = json['current_page'];
    lastPage = json['last_page'];
    perPage = json['per_page'];
    total = json['total'];
    from = json['from'];
    to = json['to'];
  }
  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['current_page'] = currentPage;
    map['last_page'] = lastPage;
    map['per_page'] = perPage;
    map['total'] = total;
    map['from'] = from;
    map['to'] = to;
    return map;
  }
}
