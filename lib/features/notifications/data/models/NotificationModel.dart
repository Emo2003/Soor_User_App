import '../../domain/entities/notification_entity.dart';
import 'NotificationData.dart';

class NotificationModel extends NotificationEntity {
  NotificationModel({
    required super.status,
    required super.message,
    super.data,
  });

  factory NotificationModel.fromJson(Map<String, dynamic> json) {
    final rawData = json['data'];

    return NotificationModel(
      status: _toBool(json['status']),
      message: json['message']?.toString() ?? '',
      data: rawData is Map<String, dynamic>
          ? NotificationData.fromJson(rawData)
          : rawData is Map
          ? NotificationData.fromJson(Map<String, dynamic>.from(rawData))
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'status': status,
      'message': message,
      if (data is NotificationData) 'data': (data as NotificationData).toJson(),
    };
  }
}

bool _toBool(dynamic value) {
  if (value is bool) return value;
  if (value is num) return value != 0;
  return value?.toString().toLowerCase() == 'true' || value?.toString() == '1';
}
