import 'package:soor_app/features/notifications/domain/entities/notification_items_entity.dart';
sealed class NotificationState {}

class NotificationInitial extends NotificationState {}

class NotificationsLoading extends NotificationState {}

//notifications states
class NotificationsSuccess extends NotificationState {
  final List<NotificationItemsEntity> notifications;

  NotificationsSuccess(this.notifications);
}

class NotificationsFailure extends NotificationState {
  final String errorMessage;

  NotificationsFailure(this.errorMessage);
}

//unread notification states
class UnreadNotificationLoading extends NotificationState {}

class UnreadNotificationSuccess extends NotificationState {
  final int unreadCount;

  UnreadNotificationSuccess(this.unreadCount);
}

class UnreadNotificationFailure extends NotificationState {
  final String errorMessage;

  UnreadNotificationFailure(this.errorMessage);
}

class MarkNotificationLoading extends NotificationState {}

class MarkNotificationSuccess extends NotificationState {
  final String message;

  MarkNotificationSuccess(this.message);
}

class MarkNotificationFailure extends NotificationState {
  final String errorMessage;

  MarkNotificationFailure(this.errorMessage);
}

//delete notification states
class DeleteNotificationLoading extends NotificationState {}

class DeleteNotificationSuccess extends NotificationState {
  final String message;

  DeleteNotificationSuccess(this.message);
}

class DeleteNotificationFailure extends NotificationState {
  final String errorMessage;

  DeleteNotificationFailure(this.errorMessage);
}
