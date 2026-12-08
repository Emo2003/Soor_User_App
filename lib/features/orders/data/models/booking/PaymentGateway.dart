import 'package:soor_app/features/orders/domain/entities/payment_gateway_entity.dart';

class PaymentGateway extends PaymentGatewayEntity {
  PaymentGateway({
    super.gateway,
    super.transactionNo,
    super.orderNumber,
    super.paymentUrl,
    super.error,
  });

  PaymentGateway.fromJson(dynamic json) {
    gateway = json['gateway'];
    transactionNo = json['transaction_no'];
    orderNumber = json['order_number'];
    paymentUrl = json['payment_url'];
    error = json['error'];
  }
  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['gateway'] = gateway;
    map['transaction_no'] = transactionNo;
    map['order_number'] = orderNumber;
    map['payment_url'] = paymentUrl;
    map['error'] = error;
    return map;
  }
}
