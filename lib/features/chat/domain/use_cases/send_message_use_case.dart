import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:soor_app/core/error/failure.dart';
import 'package:soor_app/features/chat/domain/repository/chat_repo.dart';

import '../entities/chat_models/chat_model_entity.dart';

@injectable
class SendMessageUseCase {
  ChatRepo chatRepo;

  SendMessageUseCase({required this.chatRepo});

  Future<Either<Failure, ChatModelEntity>> call({
    required int roomId,
    required String message,
  }) async {
    return await chatRepo.sendMessage(roomId: roomId, message: message);
  }
}
