import 'package:soor_app/features/chat/domain/entities/chat_messages/chat_message_entity.dart';

class ChatMessageModel extends ChatMessageEntity {
  ChatMessageModel({
    super.id,
    super.roomId,
    super.senderId,
    super.isMine,
    super.message,
    super.messageType,
    super.readAt,
    super.createdAt,
  });

  factory ChatMessageModel.fromJson(Map<String, dynamic> json) {
    return ChatMessageModel(
      id: json['id'],
      roomId: json['room_id'],
      senderId: json['sender_id'],
      isMine: json['is_mine'],
      message: json['message'],
      messageType: json['message_type'],
      readAt: json['read_at'],
      createdAt: json['created_at'],
    );
  }
}
