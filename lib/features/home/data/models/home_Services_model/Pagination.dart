import '../../../domain/entities/services_entities/services_pagination_entity.dart';

class ServicesPagination extends ServicesPaginationEntity {
  ServicesPagination({
    super.currentPage,
    super.lastPage,
    super.perPage,
    super.total,
    super.from,
    super.to,
  });

  ServicesPagination.fromJson(Map<String, dynamic> json) {
    currentPage = json['current_page'];
    lastPage = json['last_page'];
    perPage = json['per_page'];
    total = json['total'];
    from = json['from'];
    to = json['to'];
  }

  Map<String, dynamic> toJson() {
    return {
      'current_page': currentPage,
      'last_page': lastPage,
      'per_page': perPage,
      'total': total,
      'from': from,
      'to': to,
    };
  }
}