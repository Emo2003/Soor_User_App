import 'service_entity.dart';
import 'services_pagination_entity.dart';

class ServicesEntity {
  bool? status;
  String? message;
  List<ServiceEntity>? data;
  ServicesPaginationEntity? pagination;

  ServicesEntity({this.status, this.message, this.data, this.pagination});
}
