import 'Data.dart';

import 'package:soor_app/features/chat/domain/entities/unread_chats/unread_chats_entity.dart';

class UnreadChats extends UnreadChatsEntity {
  UnreadChats({super.status, super.data});

  UnreadChats.fromJson(dynamic json)
    : super(
        status: json['status'],
        data: json['data'] != null ? Data.fromJson(json['data']) : null,
      );

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['status'] = status;
    if (data != null) {
      map['data'] = {
        'total_unread_count': data?.totalUnreadCount,
        if (data?.rooms != null)
          'rooms': data!.rooms!
              .map(
                (room) => {
                  'room_id': room.roomId,
                  'booking_id': room.bookingId,
                  'booking_number': room.bookingNumber,
                  'unread_count': room.unreadCount,
                },
              )
              .toList(),
      };
    }
    return map;
  }
}
