import 'MessagesData.dart';

import 'package:soor_app/features/chat/domain/entities/chat_messages/chat_messages_entity.dart';

class ChatMessagesModel extends ChatMessagesEntity {
  ChatMessagesModel({super.status, super.message, super.data});

  factory ChatMessagesModel.fromJson(Map<String, dynamic> json) {
    return ChatMessagesModel(
      status: json['status'],
      message: json['message'],
      data: json['data'] != null ? MessagesData.fromJson(json['data']) : null,
    );
  }
}
