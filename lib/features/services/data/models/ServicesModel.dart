import 'Pagination.dart';
import '../../domain/entities/services_entity.dart';
import 'ServicesData.dart';

class ServicesModel extends ServicesEntity {
  ServicesModel({super.status, super.message, super.data, super.pagination});

  ServicesModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    message = json['message'];

    if (json['data'] != null) {
      final responseData = json['data'];

      data = (responseData['data'] as List?)
          ?.map((e) => ServicesData.fromJson(e))
          .toList();

      pagination = responseData['pagination'] != null
          ? ServicesPagination.fromJson(responseData['pagination'])
          : null;
    }
  }

  Map<String, dynamic> toJson() {
    return {
      'status': status,
      'message': message,
      'data': {
        'data': data?.map((e) => (e as ServicesData).toJson()).toList(),
        'pagination': (pagination as ServicesPagination?)?.toJson(),
      },
    };
  }
}
