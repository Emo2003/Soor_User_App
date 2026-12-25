import 'package:soor_app/features/chat/data/models/chat_models/ChatModel.dart';
import 'package:soor_app/features/chat/data/models/start_chat_model/StartModel.dart';
import 'package:soor_app/features/chat/data/models/unread_chats/UnreadChats.dart';

import '../models/chat_messages/ChatMessages.dart';

abstract class ChatDataSource {
  Future<List<ChatRoom>> getChatRooms({required int page});

  Future<StartModel> startChat({required int bookingId, required int guardId});

  Future<ChatMessagesModel> getMessagesForChat({
    required int page,
    required int roomId,
  });

  Future<ChatModel> sendMessage({required int roomId, required String message});

  Future<UnreadChats> getUnreadChats();
}
