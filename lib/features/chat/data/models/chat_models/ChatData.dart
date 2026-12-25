import 'ChatModel.dart';
import 'Pagination.dart';

import 'package:soor_app/features/chat/domain/entities/chat_models/chat_data_entity.dart';

class ChatData extends ChatDataEntity {
  ChatData({required List<ChatRoom> chats, required PaginationModel pagination})
    : super(chats: chats, pagination: pagination);

  factory ChatData.fromJson(Map<String, dynamic> json) {
    return ChatData(
      chats: (json['data'] as List? ?? [])
          .map((e) => ChatRoom.fromJson(e))
          .toList(),
      pagination: PaginationModel.fromJson(json['pagination'] ?? {}),
    );
  }
}
