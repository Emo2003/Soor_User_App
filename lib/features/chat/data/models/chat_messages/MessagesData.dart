import 'ChatMessagesModel.dart';

import 'package:soor_app/features/chat/domain/entities/chat_messages/messages_data_entity.dart';

class MessagesData extends MessagesDataEntity {
  MessagesData({List<ChatMessageModel>? messages}) : super(messages: messages);

  factory MessagesData.fromJson(Map<String, dynamic> json) {
    return MessagesData(
      messages: json['data'] != null
          ? (json['data'] as List)
                .map((e) => ChatMessageModel.fromJson(e))
                .toList()
          : [],
    );
  }
}
