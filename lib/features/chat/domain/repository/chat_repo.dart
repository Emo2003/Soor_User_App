import 'package:dartz/dartz.dart';
import 'package:soor_app/features/chat/domain/entities/chat_models/chat_model_entity.dart';
import 'package:soor_app/features/chat/domain/entities/start_chat_model/start_model_entity.dart';
import 'package:soor_app/features/chat/domain/entities/unread_chats/unread_chats_entity.dart';

import '../../../../core/error/failure.dart';
import '../entities/chat_messages/chat_messages_entity.dart';
import '../entities/chat_models/chat_room_entity.dart';

abstract class ChatRepo {
  Future<Either<Failure, List<ChatRoomEntity>>> getChatRooms({required int page});

  Future<Either<Failure, StartModelEntity>> startChat({
    required int bookingId,
    required int guardId,
  });

  Future<Either<Failure, ChatMessagesEntity>> getMessagesForChat({
    required int page,
    required int roomId,
  });

  Future<Either<Failure, ChatModelEntity>> sendMessage({
    required int roomId,
    required String message,
  });

  Future<Either<Failure, UnreadChatsEntity>> getUnreadChats();
}
