import 'Service.dart';
import 'User.dart';
import 'Location.dart';
import 'PriceSnapshot.dart';
import 'Timeline.dart';

import 'package:soor_app/features/orders/domain/entities/booking_entity.dart';

class Booking extends BookingEntity {
  Booking({
    super.id,
    super.bookingNumber,
    super.service,
    super.user,
    super.location,
    super.startDatetime,
    super.startDate,
    super.startTime,
    super.endDatetime,
    super.endDate,
    super.endTime,
    super.endTimeFormatted,
    super.durationHours,
    super.guardsCount,
    super.acceptedGuardsCount,
    super.remainingSpots,
    super.remainingSpotsText,
    super.guardPayout,
    super.guardHourlyRate,
    super.guardOvertimeHourlyRate,
    super.dressType,
    super.dressTypeName,
    super.language,
    super.languageName,
    super.hasCoordinator,
    super.coordinatorName,
    super.coordinatorPhone,
    super.additionalNotes,
    super.paymentMethod,
    super.couponCode,
    super.couponDiscountType,
    super.couponDiscountValue,
    super.servicePricePerHour,
    super.hourlyRate,
    super.overtimeHourlyRate,
    super.overtimeHours,
    super.baseAmount,
    super.overtimeAmount,
    super.serviceAmount,
    super.subtotal,
    super.discountAmount,
    super.taxPercentage,
    super.taxAmount,
    super.totalPrice,
    super.priceSnapshot,
    super.extensions,
    super.hoursUntilStart,
    super.canBeModified,
    super.status,
    super.paymentStatus,
    super.walletPaidAmount,
    super.cancellationDetails,
    super.timeline,
    super.paymentTransactionId,
    super.paymentUrl,
    super.wafeqInvoiceId,
    super.wafeqInvoiceNumber,
    super.wafeqStatus,
    super.wafeqPdfUrl,
    super.wafeqPdfProxyUrl,
    super.invoicePdfUrl,
    super.invoiceDownloadUrl,
    super.isGroupBooking,
    super.guardStatus,
    super.guardProgressStatus,
    super.guardFinancials,
    super.guards,
    super.rating,
    super.ratingComment,
    super.createdAt,
    super.updatedAt,
    super.chatRoom,
    super.hasIncidents,
  });

  factory Booking.fromJson(Map<String, dynamic> json) {
    return Booking(
      id: json['id'],
      bookingNumber: json['booking_number'],

      service: json['service'] != null
          ? Service.fromJson(json['service'])
          : null,

      user: json['user'] != null ? User.fromJson(json['user']) : null,

      location: json['location'] != null
          ? Location.fromJson(json['location'])
          : null,

      startDatetime: json['start_datetime'],
      startDate: json['start_date'],
      startTime: json['start_time'],
      endDatetime: json['end_datetime'],
      endDate: json['end_date'],
      endTime: json['end_time'],
      endTimeFormatted: json['end_time_formatted'],

      durationHours: json['duration_hours'],
      guardsCount: json['guards_count'],
      acceptedGuardsCount: json['accepted_guards_count'],
      remainingSpots: json['remaining_spots'],
      remainingSpotsText: json['remaining_spots_text'],

      guardPayout: json['guard_payout'],
      guardHourlyRate: json['guard_hourly_rate'],
      guardOvertimeHourlyRate: json['guard_overtime_hourly_rate'],

      dressType: json['dress_type'],
      dressTypeName: json['dress_type_name'],
      language: json['language'],
      languageName: json['language_name'],

      hasCoordinator: json['has_coordinator'],
      coordinatorName: json['coordinator_name'],
      coordinatorPhone: json['coordinator_phone'],
      additionalNotes: json['additional_notes'],

      paymentMethod: json['payment_method'],
      couponCode: json['coupon_code'],
      couponDiscountType: json['coupon_discount_type'],
      couponDiscountValue: json['coupon_discount_value'],

      servicePricePerHour: json['service_price_per_hour'],
      hourlyRate: json['hourly_rate'],
      overtimeHourlyRate: json['overtime_hourly_rate'],
      overtimeHours: json['overtime_hours'],

      baseAmount: json['base_amount'],
      overtimeAmount: json['overtime_amount'],
      serviceAmount: json['service_amount'],
      subtotal: json['subtotal'],
      discountAmount: json['discount_amount'],
      taxPercentage: json['tax_percentage'],
      taxAmount: json['tax_amount'],
      totalPrice: json['total_price'],

      priceSnapshot: json['price_snapshot'] != null
          ? PriceSnapshot.fromJson(json['price_snapshot'])
          : null,

      extensions: (json['extensions'] as List?)
          ?.map((e) => Map<String, dynamic>.from(e as Map))
          .toList(),

      hoursUntilStart: json['hours_until_start'],
      canBeModified: json['can_be_modified'],
      status: json['status'],
      paymentStatus: json['payment_status'],
      walletPaidAmount: json['wallet_paid_amount'],

      cancellationDetails: json['cancellation_details'] == null
          ? null
          : Map<String, dynamic>.from(json['cancellation_details'] as Map),

      timeline: (json['timeline'] as List?)
          ?.map((e) => Timeline.fromJson(e))
          .toList(),

      paymentTransactionId: json['payment_transaction_id'],
      paymentUrl: json['payment_url'],

      wafeqInvoiceId: json['wafeq_invoice_id'],
      wafeqInvoiceNumber: json['wafeq_invoice_number'],
      wafeqStatus: json['wafeq_status'],
      wafeqPdfUrl: json['wafeq_pdf_url'],
      wafeqPdfProxyUrl: json['wafeq_pdf_proxy_url'],
      invoicePdfUrl: json['invoice_pdf_url'],
      invoiceDownloadUrl: json['invoice_download_url'],

      isGroupBooking: json['is_group_booking'],
      guardStatus: json['guard_status'],
      guardProgressStatus: json['guard_progress_status'],

      guardFinancials: json['guard_financials'] == null
          ? null
          : Map<String, dynamic>.from(json['guard_financials'] as Map),

      guards: (json['guards'] as List?)
          ?.map((e) => Map<String, dynamic>.from(e as Map))
          .toList(),

      rating: (json['rating'] as List?)
          ?.map((e) => Map<String, dynamic>.from(e as Map))
          .toList(),

      ratingComment: json['rating_comment'],
      createdAt: json['created_at'],
      updatedAt: json['updated_at'],

      chatRoom: json['chat_room'] == null
          ? null
          : Map<String, dynamic>.from(json['chat_room'] as Map),

      hasIncidents: json['has_incidents'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'booking_number': bookingNumber,
      'service': (service as Service?)?.toJson(),
      'user': (user as User?)?.toJson(),
      'location': (location as Location?)?.toJson(),
      'start_datetime': startDatetime,
      'start_date': startDate,
      'start_time': startTime,
      'end_datetime': endDatetime,
      'end_date': endDate,
      'end_time': endTime,
      'end_time_formatted': endTimeFormatted,
      'duration_hours': durationHours,
      'guards_count': guardsCount,
      'accepted_guards_count': acceptedGuardsCount,
      'remaining_spots': remainingSpots,
      'remaining_spots_text': remainingSpotsText,
      'guard_payout': guardPayout,
      'guard_hourly_rate': guardHourlyRate,
      'guard_overtime_hourly_rate': guardOvertimeHourlyRate,
      'dress_type': dressType,
      'dress_type_name': dressTypeName,
      'language': language,
      'language_name': languageName,
      'has_coordinator': hasCoordinator,
      'coordinator_name': coordinatorName,
      'coordinator_phone': coordinatorPhone,
      'additional_notes': additionalNotes,
      'payment_method': paymentMethod,
      'coupon_code': couponCode,
      'coupon_discount_type': couponDiscountType,
      'coupon_discount_value': couponDiscountValue,
      'service_price_per_hour': servicePricePerHour,
      'hourly_rate': hourlyRate,
      'overtime_hourly_rate': overtimeHourlyRate,
      'overtime_hours': overtimeHours,
      'base_amount': baseAmount,
      'overtime_amount': overtimeAmount,
      'service_amount': serviceAmount,
      'subtotal': subtotal,
      'discount_amount': discountAmount,
      'tax_percentage': taxPercentage,
      'tax_amount': taxAmount,
      'total_price': totalPrice,
      'price_snapshot': (priceSnapshot as PriceSnapshot?)?.toJson(),
      'extensions': extensions,
      'hours_until_start': hoursUntilStart,
      'can_be_modified': canBeModified,
      'status': status,
      'payment_status': paymentStatus,
      'wallet_paid_amount': walletPaidAmount,
      'cancellation_details': cancellationDetails,
      'timeline': timeline?.map((e) => (e as Timeline).toJson()).toList(),
      'payment_transaction_id': paymentTransactionId,
      'payment_url': paymentUrl,
      'wafeq_invoice_id': wafeqInvoiceId,
      'wafeq_invoice_number': wafeqInvoiceNumber,
      'wafeq_status': wafeqStatus,
      'wafeq_pdf_url': wafeqPdfUrl,
      'wafeq_pdf_proxy_url': wafeqPdfProxyUrl,
      'invoice_pdf_url': invoicePdfUrl,
      'invoice_download_url': invoiceDownloadUrl,
      'is_group_booking': isGroupBooking,
      'guard_status': guardStatus,
      'guard_progress_status': guardProgressStatus,
      'guard_financials': guardFinancials,
      'guards': guards,
      'rating': rating,
      'rating_comment': ratingComment,
      'created_at': createdAt,
      'updated_at': updatedAt,
      'chat_room': chatRoom,
      'has_incidents': hasIncidents,
    };
  }
}
