import 'location_entity.dart';
import 'price_snapshot_entity.dart';
import 'service_entity.dart';
import 'timeline_entity.dart';
import 'user_entity.dart';

class BookingEntity {
  final num? id;
  final String? bookingNumber;
  final ServiceEntity? service;
  final UserEntity? user;
  final LocationEntity? location;
  final String? startDatetime;
  final String? startDate;
  final String? startTime;
  final String? endDatetime;
  final String? endDate;
  final String? endTime;
  final String? endTimeFormatted;
  final num? durationHours;
  final num? guardsCount;
  final num? acceptedGuardsCount;
  final num? remainingSpots;
  final String? remainingSpotsText;
  final num? guardPayout;
  final num? guardHourlyRate;
  final num? guardOvertimeHourlyRate;
  final num? dressType;
  final String? dressTypeName;
  final num? language;
  final String? languageName;
  final bool? hasCoordinator;
  final String? coordinatorName;
  final String? coordinatorPhone;
  final String? additionalNotes;
  final String? paymentMethod;
  final dynamic couponCode;
  final dynamic couponDiscountType;
  final dynamic couponDiscountValue;
  final num? servicePricePerHour;
  final num? hourlyRate;
  final num? overtimeHourlyRate;
  final num? overtimeHours;
  final num? baseAmount;
  final num? overtimeAmount;
  final num? serviceAmount;
  final num? subtotal;
  final num? discountAmount;
  final num? taxPercentage;
  final num? taxAmount;
  final num? totalPrice;
  final PriceSnapshotEntity? priceSnapshot;
  final List<Map<String, dynamic>>? extensions;
  final num? hoursUntilStart;
  final bool? canBeModified;
  final String? status;
  final String? paymentStatus;
  final num? walletPaidAmount;
  final Map<String, dynamic>? cancellationDetails;
  final List<TimelineEntity>? timeline;
  final String? paymentTransactionId;
  final String? paymentUrl;
  final dynamic wafeqInvoiceId;
  final dynamic wafeqInvoiceNumber;
  final dynamic wafeqStatus;
  final dynamic wafeqPdfUrl;
  final dynamic wafeqPdfProxyUrl;
  final dynamic invoicePdfUrl;
  final dynamic invoiceDownloadUrl;
  final bool? isGroupBooking;
  final dynamic guardStatus;
  final dynamic guardProgressStatus;
  final Map<String, dynamic>? guardFinancials;
  final List<Map<String, dynamic>>? guards;
  final List<Map<String, dynamic>>? rating;
  final String? ratingComment;
  final String? createdAt;
  final String? updatedAt;
  final Map<String, dynamic>? chatRoom;
  final bool? hasIncidents;

  const BookingEntity({
    this.id,
    this.bookingNumber,
    this.service,
    this.user,
    this.location,
    this.startDatetime,
    this.startDate,
    this.startTime,
    this.endDatetime,
    this.endDate,
    this.endTime,
    this.endTimeFormatted,
    this.durationHours,
    this.guardsCount,
    this.acceptedGuardsCount,
    this.remainingSpots,
    this.remainingSpotsText,
    this.guardPayout,
    this.guardHourlyRate,
    this.guardOvertimeHourlyRate,
    this.dressType,
    this.dressTypeName,
    this.language,
    this.languageName,
    this.hasCoordinator,
    this.coordinatorName,
    this.coordinatorPhone,
    this.additionalNotes,
    this.paymentMethod,
    this.couponCode,
    this.couponDiscountType,
    this.couponDiscountValue,
    this.servicePricePerHour,
    this.hourlyRate,
    this.overtimeHourlyRate,
    this.overtimeHours,
    this.baseAmount,
    this.overtimeAmount,
    this.serviceAmount,
    this.subtotal,
    this.discountAmount,
    this.taxPercentage,
    this.taxAmount,
    this.totalPrice,
    this.priceSnapshot,
    this.extensions,
    this.hoursUntilStart,
    this.canBeModified,
    this.status,
    this.paymentStatus,
    this.walletPaidAmount,
    this.cancellationDetails,
    this.timeline,
    this.paymentTransactionId,
    this.paymentUrl,
    this.wafeqInvoiceId,
    this.wafeqInvoiceNumber,
    this.wafeqStatus,
    this.wafeqPdfUrl,
    this.wafeqPdfProxyUrl,
    this.invoicePdfUrl,
    this.invoiceDownloadUrl,
    this.isGroupBooking,
    this.guardStatus,
    this.guardProgressStatus,
    this.guardFinancials,
    this.guards,
    this.rating,
    this.ratingComment,
    this.createdAt,
    this.updatedAt,
    this.chatRoom,
    this.hasIncidents,
  });
}
