import 'package:soor_app/features/orders/domain/entities/price_snapshot_entity.dart';

class PriceSnapshot extends PriceSnapshotEntity {
  PriceSnapshot({
    super.serviceId,
    super.serviceName,
    super.serviceNameEn,
    super.hourlyRate,
    super.overtimeHourlyRate,
    super.durationHours,
    super.overtimeHours,
    super.guardsCount,
    super.baseAmount,
    super.overtimeAmount,
    super.grossServiceAmount,
    super.couponCode,
    super.couponDiscountType,
    super.couponDiscountValue,
    super.discountAmount,
    super.subtotal,
    super.taxPercentage,
    super.taxAmount,
    super.totalPrice,
    super.currency,
    super.capturedAt,
  });

  PriceSnapshot.fromJson(dynamic json) {
    serviceId = json['service_id'];
    serviceName = json['service_name'];
    serviceNameEn = json['service_name_en'];
    hourlyRate = json['hourly_rate'];
    overtimeHourlyRate = json['overtime_hourly_rate'];
    durationHours = json['duration_hours'];
    overtimeHours = json['overtime_hours'];
    guardsCount = json['guards_count'];
    baseAmount = json['base_amount'];
    overtimeAmount = json['overtime_amount'];
    grossServiceAmount = json['gross_service_amount'];
    couponCode = json['coupon_code'];
    couponDiscountType = json['coupon_discount_type'];
    couponDiscountValue = json['coupon_discount_value'];
    discountAmount = json['discount_amount'];
    subtotal = json['subtotal'];
    taxPercentage = json['tax_percentage'];
    taxAmount = json['tax_amount'];
    totalPrice = json['total_price'];
    currency = json['currency'];
    capturedAt = json['captured_at'];
  }
  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['service_id'] = serviceId;
    map['service_name'] = serviceName;
    map['service_name_en'] = serviceNameEn;
    map['hourly_rate'] = hourlyRate;
    map['overtime_hourly_rate'] = overtimeHourlyRate;
    map['duration_hours'] = durationHours;
    map['overtime_hours'] = overtimeHours;
    map['guards_count'] = guardsCount;
    map['base_amount'] = baseAmount;
    map['overtime_amount'] = overtimeAmount;
    map['gross_service_amount'] = grossServiceAmount;
    map['coupon_code'] = couponCode;
    map['coupon_discount_type'] = couponDiscountType;
    map['coupon_discount_value'] = couponDiscountValue;
    map['discount_amount'] = discountAmount;
    map['subtotal'] = subtotal;
    map['tax_percentage'] = taxPercentage;
    map['tax_amount'] = taxAmount;
    map['total_price'] = totalPrice;
    map['currency'] = currency;
    map['captured_at'] = capturedAt;
    return map;
  }
}
