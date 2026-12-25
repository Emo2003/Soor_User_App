import 'package:flutter_test/flutter_test.dart';
import 'package:soor_app/features/orders/data/models/booking_request_model.dart';

void main() {
  test('copyWith preserves fields not included in an update', () {
    final booking = BookingRequestModel.empty().copyWith(
      serviceId: '42',
      city: 'Riyadh',
      lat: '24.7',
      guardsCount: '2',
    );

    final updated = booking.copyWith(areaName: 'Olaya', city: null);

    expect(updated.serviceId, '42');
    expect(updated.city, 'Riyadh');
    expect(updated.lat, '24.7');
    expect(updated.guardsCount, '2');
    expect(updated.areaName, 'Olaya');
  });
}
