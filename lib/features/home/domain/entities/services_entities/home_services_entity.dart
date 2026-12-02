import 'services_entity.dart';
import 'services_pagination_entity.dart';

class HomeServicesEntity {
  bool? status;
  String? message;
  List<ServicesEntity>? data;
  ServicesPaginationEntity? pagination;

  HomeServicesEntity({
    this.status,
    this.message,
    this.data,
    this.pagination,
  });
}