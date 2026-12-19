import 'package:injectable/injectable.dart';
import 'package:soor_app/core/const/constant.dart';
import 'package:soor_app/core/network/network_services.dart';
import 'package:soor_app/features/chat/data/data_source/chat_data_source.dart';
import 'package:soor_app/features/chat/data/models/chat_messages/ChatMessages.dart';
import 'package:soor_app/features/chat/data/models/chat_models/ChatModel.dart';
import 'package:soor_app/features/chat/data/models/start_chat_model/StartModel.dart';
import 'package:soor_app/features/chat/data/models/unread_chats/UnreadChats.dart';

@Injectable(as: ChatDataSource)
class ChatDataSourceImp implements ChatDataSource {
  NetworkService networkService;

  ChatDataSourceImp({required this.networkService});

  @override
  Future<List<ChatRoom>> getChatRooms({required int page}) async {
    final response = await networkService.dio.get(
      Constant.chatRooms,
      queryParameters: {'per_page': page},
    );

    final data = response.data['data']['data'] as List;

    return data.map((e) => ChatRoom.fromJson(e)).toList();
  }

  @override
  Future<ChatMessagesModel> getMessagesForChat({
    required int page,
    required int roomId,
  }) async {
    final response = await networkService.dio.get(
      "${Constant.chatRooms}/$roomId/messages",
      queryParameters: {'per_page': page},
    );
    return ChatMessagesModel.fromJson(response.data);
  }

  @override
  Future<UnreadChats> getUnreadChats() async {
    final response = await networkService.dio.get(Constant.unreadChat);
    return UnreadChats.fromJson(response.data);
  }

  @override
  Future<ChatModel> sendMessage({
    required int roomId,
    required String message,
  }) async {
    final response = await networkService.dio.post(
      "${Constant.chatRooms}/$roomId/messages",
      data: {"message": message},

    );
    return ChatModel.fromJson(response.data);
  }

  @override
  Future<StartModel> startChat({
    required int bookingId,
    required int guardId,
  }) async {
    final response = await networkService.dio.post(
      Constant.startChat,
      data: {"booking_id": bookingId, "guard_id": guardId},
    );
    return StartModel.fromJson(response.data);
  }
}
