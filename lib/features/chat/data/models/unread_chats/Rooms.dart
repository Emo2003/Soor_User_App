import 'package:soor_app/features/chat/domain/entities/unread_chats/rooms_entity.dart';

class Rooms extends RoomsEntity {
  Rooms({
    super.roomId,
    super.bookingId,
    super.bookingNumber,
    super.unreadCount,
  });

  Rooms.fromJson(dynamic json)
    : super(
        roomId: json['room_id'],
        bookingId: json['booking_id'],
        bookingNumber: json['booking_number'],
        unreadCount: json['unread_count'],
      );

  Map<String, dynamic> toJson() => {
    'room_id': roomId,
    'booking_id': bookingId,
    'booking_number': bookingNumber,
    'unread_count': unreadCount,
  };
}
