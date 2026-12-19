import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:soor_app/features/chat/domain/repository/chat_repo.dart';

import '../../../../core/error/failure.dart';
import '../entities/start_chat_model/start_model_entity.dart';

@injectable
class StartChatUseCase {
  ChatRepo chatRepo;

  StartChatUseCase({required this.chatRepo});

  Future<Either<Failure, StartModelEntity>> call({
    required int bookingId,
    required int guardId,
  }) async {
    return await chatRepo.startChat(bookingId: bookingId, guardId: guardId);
  }
}
