import 'Links.dart';
import '../../domain/entities/notification_data_entity.dart';
import '../../domain/entities/notification_items_entity.dart';

class NotificationData extends NotificationDataEntity {
  NotificationData({
    required super.currentPage,
    required super.notifications,
    super.firstPageUrl,
    super.from,
    required super.unreadCount,
    super.lastPage,
    super.lastPageUrl,
    required super.links,
    super.nextPageUrl,
    super.path,
    super.perPage,
    super.prevPageUrl,
    super.to,
    super.total,
  });

  factory NotificationData.fromJson(Map<String, dynamic> json) {
    final rawData = json['data'];
    final responseData = rawData is Map
        ? Map<String, dynamic>.from(rawData)
        : json;
    final rawNotifications =
        responseData['data'] ??
        responseData['notifications'] ??
        responseData['notification-data'];

    return NotificationData(
      currentPage: _toInt(responseData['current_page']) ?? 1,
      unreadCount:
          _toInt(responseData['unread_count']) ??
          _toInt(json['unread_count']) ??
          0,
      notifications: rawNotifications is List
          ? rawNotifications
                .whereType<Map>()
                .map(
                  (item) => NotificationItem.fromJson(
                    Map<String, dynamic>.from(item),
                  ),
                )
                .toList()
          : <NotificationItem>[],
      firstPageUrl: responseData['first_page_url']?.toString(),
      from: _toInt(responseData['from']),
      lastPage: _toInt(responseData['last_page']),
      lastPageUrl: responseData['last_page_url']?.toString(),
      links: responseData['links'] is List
          ? (responseData['links'] as List)
                .whereType<Map>()
                .map(
                  (link) => NotificationLink.fromJson(
                    Map<String, dynamic>.from(link),
                  ),
                )
                .toList()
          : <NotificationLink>[],
      nextPageUrl: responseData['next_page_url']?.toString(),
      path: responseData['path']?.toString(),
      perPage: _toInt(responseData['per_page']),
      prevPageUrl: responseData['prev_page_url']?.toString(),
      to: _toInt(responseData['to']),
      total: _toInt(responseData['total']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'current_page': currentPage,
      'unread_count': unreadCount,
      'data': notifications
          .whereType<NotificationItem>()
          .map((item) => item.toJson())
          .toList(),
      'first_page_url': firstPageUrl,
      'from': from,
      'last_page': lastPage,
      'last_page_url': lastPageUrl,
      'links': links
          .whereType<NotificationLink>()
          .map((link) => link.toJson())
          .toList(),
      'next_page_url': nextPageUrl,
      'path': path,
      'per_page': perPage,
      'prev_page_url': prevPageUrl,
      'to': to,
      'total': total,
    };
  }
}

class NotificationItem extends NotificationItemsEntity {
  NotificationItem({
    required super.id,
    required super.type,
    required super.title,
    required super.name,
    required super.details,
    super.bookingId,
    super.withId,
    required super.actionDestination,
    super.urlLink,
    super.img,
    required super.isRead,
    super.sentAt,
    super.createdAt,
  });

  factory NotificationItem.fromJson(Map<String, dynamic> json) {
    return NotificationItem(
      id: _toInt(json['id']) ?? 0,
      type: json['type']?.toString() ?? '',
      title: json['title']?.toString() ?? '',
      name: json['name']?.toString() ?? '',
      details: json['details']?.toString() ?? '',
      bookingId: _toInt(json['booking_id']),
      withId: _toInt(json['with_id']),
      actionDestination: json['action_destination']?.toString() ?? 'none',
      urlLink: json['url_link']?.toString(),
      img: json['img']?.toString(),
      isRead: _toBool(json['is_read']),
      sentAt: _toDateTime(json['sent_at']),
      createdAt: _toDateTime(json['created_at']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'type': type,
      'title': title,
      'name': name,
      'details': details,
      'booking_id': bookingId,
      'with_id': withId,
      'action_destination': actionDestination,
      'url_link': urlLink,
      'img': img,
      'is_read': isRead,
      'sent_at': sentAt?.toIso8601String(),
      'created_at': createdAt?.toIso8601String(),
    };
  }
}

int? _toInt(dynamic value) {
  if (value is int) return value;
  if (value is num) return value.toInt();
  return int.tryParse(value?.toString() ?? '');
}

DateTime? _toDateTime(dynamic value) {
  if (value is String && value.isNotEmpty) {
    return DateTime.tryParse(value);
  }
  return null;
}

bool _toBool(dynamic value) {
  if (value is bool) return value;
  if (value is num) return value != 0;
  return value?.toString() == '1' || value?.toString().toLowerCase() == 'true';
}
