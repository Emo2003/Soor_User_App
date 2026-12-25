import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:soor_app/core/error/failure.dart';
import 'package:soor_app/features/chat/domain/repository/chat_repo.dart';

import '../entities/chat_messages/chat_messages_entity.dart';

@injectable
class ChatMessagesUseCase {
  ChatRepo chatRepo;

  ChatMessagesUseCase({required this.chatRepo});

  Future<Either<Failure, ChatMessagesEntity>> call({
    required int roomId,
    required int page,
  }) async {
    return await chatRepo.getMessagesForChat(roomId: roomId, page: page);
  }
}
