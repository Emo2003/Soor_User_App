import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:soor_app/features/chat/domain/use_cases/chat_messages_use_Case.dart';
import 'package:soor_app/features/chat/domain/use_cases/chats_room_use_case.dart';
import 'package:soor_app/features/chat/domain/use_cases/chats_unread_use_case.dart';
import 'package:soor_app/features/chat/domain/use_cases/send_message_use_case.dart';
import 'package:soor_app/features/chat/domain/use_cases/start_chat_use_case.dart';
import 'package:soor_app/features/chat/presentation/view_model/chat_state.dart';

@injectable
class ChatCubit extends Cubit<ChatState> {
  ChatMessagesUseCase chatMessagesUseCase;
  ChatsUnreadUseCase chatsUnreadUseCase;
  ChatsRoomUseCase chatsRoomUseCase;
  SendMessageUseCase sendMessageUseCase;
  StartChatUseCase startChatUseCase;

  ChatCubit({
    required this.chatMessagesUseCase,
    required this.chatsUnreadUseCase,
    required this.chatsRoomUseCase,
    required this.sendMessageUseCase,
    required this.startChatUseCase,
  }) : super(ChatInitial());
  int currentPage = 1;

  static ChatCubit get(BuildContext context) => BlocProvider.of(context);

  Future<void> getChatMessages({required int roomId}) async {
    emit(ChatMessagesLoading());
    final result = await chatMessagesUseCase.call(roomId: roomId, page: currentPage);
    result.fold(
      (failure) => emit(ChatMessagesError(message: failure.message)),
      (messagesData) =>
          emit(ChatMessagesSuccess(messagesData: messagesData.data!)),
    );
  }

  Future<void> getUnreadChats() async {
    emit(UnreadChatsLoading());
    final result = await chatsUnreadUseCase.call();
    result.fold(
      (failure) => emit(ChatMessagesError(message: failure.message)),
      (unreadCount) => emit(
        UnreadChatsSuccess(unreadCount: unreadCount.data!.totalUnreadCount!),
      ),
    );
  }

  Future<void> sendMessage({
    required int roomId,
    required String message,
  }) async {
    emit(SendMessageLoading());
    final result = await sendMessageUseCase.call(
      roomId: roomId,
      message: message,
    );
    result.fold(
      (failure) => emit(SendMessageError(message: failure.message)),
      (chatModel) => emit(SendMessageSuccess(message: chatModel.message)),
    );
  }

  Future<void> startChat({required int bookingId, required int guardId}) async {
    emit(ChatStartLoading());
    final result = await startChatUseCase.call(
      bookingId: bookingId,
      guardId: guardId,
    );
    result.fold(
      (failure) => emit(ChatStartError(message: failure.message)),
      (chatRoom) => emit(ChatStartSuccess(message: chatRoom.message!)),
    );
  }

  Future<void> getChatRoom() async {
    emit(ChatRoomsLoading());
    final result = await chatsRoomUseCase.call(page: currentPage);
    result.fold(
      (failure) => emit(ChatRoomsError(message: failure.message)),
      (chatRoom) => emit(ChatRoomsSuccess(chatRooms: chatRoom)),
    );
  }
}
