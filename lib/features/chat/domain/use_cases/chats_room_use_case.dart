import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:soor_app/features/chat/domain/entities/chat_models/chat_room_entity.dart';
import 'package:soor_app/features/chat/domain/repository/chat_repo.dart';

import '../../../../core/error/failure.dart';

@injectable
class ChatsRoomUseCase {
  ChatRepo chatRepo;

  ChatsRoomUseCase({required this.chatRepo});

  Future<Either<Failure, List<ChatRoomEntity>>> call({required int page}) async {
    return await chatRepo.getChatRooms(page: page);
  }
}
