import 'notification_data_entity.dart';

class NotificationEntity {
  final bool status;
  final String message;
  final NotificationDataEntity? data;

  NotificationEntity({required this.status, required this.message, this.data});
}
