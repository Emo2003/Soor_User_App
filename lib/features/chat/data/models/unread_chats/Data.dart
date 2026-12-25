import 'Rooms.dart';

import 'package:soor_app/features/chat/domain/entities/unread_chats/data_entity.dart';

class Data extends DataEntity {
  Data({super.totalUnreadCount, List<Rooms>? rooms}) : super(rooms: rooms);

  Data.fromJson(dynamic json)
    : super(
        totalUnreadCount: json['total_unread_count'],
        rooms: json['rooms'] != null
            ? (json['rooms'] as List)
                  .map((room) => Rooms.fromJson(room))
                  .toList()
            : null,
      );

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['total_unread_count'] = totalUnreadCount;
    if (rooms != null) {
      map['rooms'] = rooms!
          .map(
            (room) => {
              'room_id': room.roomId,
              'booking_id': room.bookingId,
              'booking_number': room.bookingNumber,
              'unread_count': room.unreadCount,
            },
          )
          .toList();
    }
    return map;
  }
}
