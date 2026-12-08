class PaymentGatewayEntity {
  String? gateway;
  String? transactionNo;
  String? orderNumber;
  String? paymentUrl;
  dynamic error;

  PaymentGatewayEntity({
    this.gateway,
    this.transactionNo,
    this.orderNumber,
    this.paymentUrl,
    this.error,
  });
}
