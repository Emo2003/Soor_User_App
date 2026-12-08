import 'package:flutter_test/flutter_test.dart';
import 'package:soor_app/features/services/data/models/ServicesData.dart';
import 'package:soor_app/features/services/data/models/ServicesModel.dart';
import 'package:soor_app/features/services/domain/entities/service_entity.dart';
import 'package:soor_app/features/services/domain/entities/services_entity.dart';

void main() {
  test('parses the response wrapper and service items into their entities', () {
    final model = ServicesModel.fromJson({
      'status': true,
      'message': 'Services loaded',
      'data': {
        'data': [
          {'id': 12, 'service_name': 'Security', 'hourly_rate': 25.5},
        ],
        'pagination': {
          'current_page': 2,
          'last_page': 5,
          'per_page': 10,
          'total': 42,
          'from': 11,
          'to': 20,
        },
      },
    });

    expect(model, isA<ServicesEntity>());
    expect(model.data, hasLength(1));
    expect(model.data!.single, isA<ServiceEntity>());
    expect(model.data!.single, isA<ServicesData>());
    expect(model.data!.single.id, 12);
    expect(model.data!.single.serviceName, 'Security');
    expect(model.data!.single.hourlyRate, 25.5);
    expect(model.pagination!.currentPage, 2);
    expect(model.pagination!.total, 42);
  });
}
