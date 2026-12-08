import 'booking_entity.dart';
import 'payment_gateway_entity.dart';

class BookingDataEntity {
  BookingEntity? booking;
  PaymentGatewayEntity? paymentGateway;

  BookingDataEntity({this.booking, this.paymentGateway});
}
