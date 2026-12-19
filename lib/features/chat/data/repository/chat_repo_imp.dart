import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:soor_app/core/error/failure.dart';
import 'package:soor_app/features/chat/data/data_source/chat_data_source.dart';
import 'package:soor_app/features/chat/domain/entities/chat_messages/chat_messages_entity.dart';
import 'package:soor_app/features/chat/domain/entities/chat_models/chat_model_entity.dart';
import 'package:soor_app/features/chat/domain/entities/start_chat_model/start_model_entity.dart';
import 'package:soor_app/features/chat/domain/entities/unread_chats/unread_chats_entity.dart';
import 'package:soor_app/features/chat/domain/repository/chat_repo.dart';

import '../../domain/entities/chat_models/chat_room_entity.dart';

@Injectable(as: ChatRepo)
class ChatRepoImp implements ChatRepo {
  ChatDataSource chatDataSource;

  ChatRepoImp({required this.chatDataSource});

  @override
  Future<Either<Failure, List<ChatRoomEntity>>> getChatRooms({
    required int page,
  }) async {
    try {
      final response = await chatDataSource.getChatRooms(page: page);
      return Right(response);
    } on DioException catch (e) {
      return Left(ServerFailure(e.response?.data['message'] ?? ''));
    } catch (e) {
      return Left(ServerFailure(ServerFailure.unexpectedError));
    }
  }

  @override
  Future<Either<Failure, ChatMessagesEntity>> getMessagesForChat({
    required int page,
    required int roomId,
  }) async {
    try {
      final response = await chatDataSource.getMessagesForChat(
        page: page,
        roomId: roomId,
      );
      return Right(response);
    } on DioException catch (e) {
      return Left(ServerFailure(e.response?.data['message'] ?? ''));
    } catch (e) {
      return Left(ServerFailure(ServerFailure.unexpectedError));
    }
  }

  @override
  Future<Either<Failure, UnreadChatsEntity>> getUnreadChats() async {
    try {
      final response = await chatDataSource.getUnreadChats();
      return Right(response);
    } on DioException catch (e) {
      return Left(ServerFailure(e.response?.data['message'] ?? ''));
    } catch (e) {
      return Left(ServerFailure(ServerFailure.unexpectedError));
    }
  }

  @override
  Future<Either<Failure, ChatModelEntity>> sendMessage({
    required int roomId,
    required String message,
  }) async {
    try {
      final response = await chatDataSource.sendMessage(
        roomId: roomId,
        message: message,
      );
      return Right(response);
    } on DioException catch (e) {
      return Left(ServerFailure(e.response?.data['message'] ?? ''));
    } catch (e) {
      return Left(ServerFailure(ServerFailure.unexpectedError));
    }
  }

  @override
  Future<Either<Failure, StartModelEntity>> startChat({
    required int bookingId,
    required int guardId,
  }) async {
    try {
      final response = await chatDataSource.startChat(
        bookingId: bookingId,
        guardId: guardId,
      );
      return Right(response);
    } on DioException catch (e) {
      return Left(ServerFailure(e.response?.data['message'] ?? ''));
    } catch (e) {
      return Left(ServerFailure(ServerFailure.unexpectedError));
    }
  }
}
