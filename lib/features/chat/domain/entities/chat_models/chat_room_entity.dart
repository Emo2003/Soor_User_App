import 'other_part_entity.dart';

class ChatRoomEntity {
  final int id;
  final int bookingId;
  final String bookingNumber;
  final String serviceTitle;
  final String bookingStatus;
  final OtherPartyEntity otherParty;
  final String? lastMessage;
  final String? lastMessageAt;
  final int unreadCount;

  ChatRoomEntity({
    required this.id,
    required this.bookingId,
    required this.bookingNumber,
    required this.serviceTitle,
    required this.bookingStatus,
    required this.otherParty,
    this.lastMessage,
    this.lastMessageAt,
    required this.unreadCount,
  });
}