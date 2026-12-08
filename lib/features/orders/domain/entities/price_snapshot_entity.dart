class PriceSnapshotEntity {
  num? serviceId;
  String? serviceName;
  String? serviceNameEn;
  num? hourlyRate;
  num? overtimeHourlyRate;
  num? durationHours;
  num? overtimeHours;
  num? guardsCount;
  num? baseAmount;
  num? overtimeAmount;
  num? grossServiceAmount;
  dynamic couponCode;
  dynamic couponDiscountType;
  dynamic couponDiscountValue;
  num? discountAmount;
  num? subtotal;
  num? taxPercentage;
  num? taxAmount;
  num? totalPrice;
  String? currency;
  String? capturedAt;

  PriceSnapshotEntity({
    this.serviceId,
    this.serviceName,
    this.serviceNameEn,
    this.hourlyRate,
    this.overtimeHourlyRate,
    this.durationHours,
    this.overtimeHours,
    this.guardsCount,
    this.baseAmount,
    this.overtimeAmount,
    this.grossServiceAmount,
    this.couponCode,
    this.couponDiscountType,
    this.couponDiscountValue,
    this.discountAmount,
    this.subtotal,
    this.taxPercentage,
    this.taxAmount,
    this.totalPrice,
    this.currency,
    this.capturedAt,
  });
}
