import 'package:soor_app/features/notifications/data/models/NotificationData.dart';
import 'package:soor_app/features/notifications/data/models/NotificationModel.dart';

abstract class NotificationDataSource {
  Future<NotificationModel> notifications({
    required int page,
    required int perPage
});

  Future<NotificationData> unReadNotification();

  Future<NotificationModel> markAsRead({required List<int> notificationsId});

  Future<NotificationModel> deleteNotification({
    required List<int> notificationsId,
  });
}
