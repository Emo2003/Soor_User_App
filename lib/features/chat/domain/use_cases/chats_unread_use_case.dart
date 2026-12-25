import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:soor_app/core/error/failure.dart';
import 'package:soor_app/features/chat/domain/repository/chat_repo.dart';

import '../entities/unread_chats/unread_chats_entity.dart';

@injectable
class ChatsUnreadUseCase {
  ChatRepo chatRepo;

  ChatsUnreadUseCase({required this.chatRepo});

  Future<Either<Failure, UnreadChatsEntity>> call() async {
    return await chatRepo.getUnreadChats();
  }
}
