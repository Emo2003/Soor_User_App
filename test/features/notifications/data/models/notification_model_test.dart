import 'package:flutter_test/flutter_test.dart';
import 'package:soor_app/features/notifications/data/models/NotificationData.dart';
import 'package:soor_app/features/notifications/data/models/NotificationModel.dart';
import 'package:soor_app/features/notifications/domain/entities/notification_entity.dart';
import 'package:soor_app/features/notifications/domain/entities/notification_items_entity.dart';

void main() {
  test('parses notification wrapper and item entities', () {
    final model = NotificationModel.fromJson({
      'status': true,
      'message': 'Notifications loaded',
      'data': {
        'current_page': 1,
        'unread_count': 2,
        'data': [
          {
            'id': 15,
            'type': 'booking',
            'title': 'Booking update',
            'name': 'Test User',
            'details': 'Your booking is ready',
            'booking_id': '42',
            'with_id': 7,
            'action_destination': 'booking',
            'url_link': null,
            'img': null,
            'is_read': 0,
            'sent_at': '2026-12-15T10:30:00Z',
            'created_at': '2026-12-15T10:29:00Z',
          },
        ],
        'links': [
          {'url': null, 'label': 'Next &raquo;', 'page': 2, 'active': false},
        ],
        'total': 1,
      },
    });

    expect(model, isA<NotificationEntity>());
    expect(model.status, isTrue);
    expect(model.message, 'Notifications loaded');
    expect(model.data, isA<NotificationData>());
    expect(model.data!.unreadCount, 2);
    expect(model.data!.notifications, hasLength(1));
    expect(model.data!.notifications.single, isA<NotificationItemsEntity>());
    expect(model.data!.notifications.single, isA<NotificationItem>());
    expect(model.data!.notifications.single.bookingId, 42);
    expect(model.data!.notifications.single.isRead, isFalse);
  });

  test('parses unread count response', () {
    final model = NotificationModel.fromJson({
      'status': true,
      'message': 'Unread count',
      'data': {'unread_count': 3},
    });

    expect(model.data, isA<NotificationData>());
    expect(model.data!.unreadCount, 3);
  });
}
