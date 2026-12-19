import 'ChatData.dart';

import 'package:soor_app/features/chat/domain/entities/chat_models/chat_model_entity.dart';
import 'package:soor_app/features/chat/domain/entities/chat_models/chat_room_entity.dart';

import 'OtherPartyModel.dart';

class ChatModel extends ChatModelEntity {
  ChatModel({
    required super.status,
    required super.message,
    required super.data,
  });

  factory ChatModel.fromJson(Map<String, dynamic> json) {
    return ChatModel(
      status: json['status'] ?? false,
      message: json['message'] ?? '',
      data: ChatData.fromJson(json['data'] ?? {}),
    );
  }
}

class ChatRoom extends ChatRoomEntity {
  ChatRoom({
    required super.id,
    required super.bookingId,
    required super.bookingNumber,
    required super.serviceTitle,
    required super.bookingStatus,
    required super.otherParty,
    super.lastMessage,
    super.lastMessageAt,
    required super.unreadCount,
  });

  factory ChatRoom.fromJson(Map<String, dynamic> json) {
    return ChatRoom(
      id: json['id'] ?? 0,
      bookingId: json['booking_id'] ?? 0,
      bookingNumber: json['booking_number'] ?? '',
      serviceTitle: json['service_title'] ?? '',
      bookingStatus: json['booking_status'] ?? '',
      otherParty: OtherPartyModel.fromJson(
        Map<String, dynamic>.from(json['other_party'] ?? const {}),
      ),
      lastMessage: json['last_message'],
      lastMessageAt: json['last_message_at'],
      unreadCount: json['unread_count'] ?? 0,
    );
  }
}

