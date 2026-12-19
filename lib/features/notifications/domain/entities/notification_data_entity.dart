import 'notification_items_entity.dart';
import 'notification_link_entity.dart';

class NotificationDataEntity {
  final int currentPage;
  final int unreadCount;
  final List<NotificationItemsEntity> notifications;
  final String? firstPageUrl;
  final int? from;
  final int? lastPage;
  final String? lastPageUrl;
  final List<NotificationLinkEntity> links;
  final String? nextPageUrl;
  final String? path;
  final int? perPage;
  final String? prevPageUrl;
  final int? to;
  final int? total;

  NotificationDataEntity({
    required this.currentPage,
    required this.notifications,
    this.firstPageUrl,
    this.from,
    required this.unreadCount,
    this.lastPage,
    this.lastPageUrl,
    required this.links,
    this.nextPageUrl,
    this.path,
    this.perPage,
    this.prevPageUrl,
    this.to,
    this.total,
  });
}