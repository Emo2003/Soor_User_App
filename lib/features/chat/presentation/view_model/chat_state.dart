import '../../domain/entities/chat_messages/messages_data_entity.dart';
import '../../domain/entities/chat_models/chat_room_entity.dart';

sealed class ChatState {}

class ChatInitial extends ChatState {}

//chat start
class ChatStartLoading extends ChatState {}

class ChatStartSuccess extends ChatState {
  final String message;

  ChatStartSuccess({required this.message});
}

class ChatStartError extends ChatState {
  final String message;

  ChatStartError({required this.message});
}

//chat messages
class ChatMessagesLoading extends ChatState {}

class ChatMessagesSuccess extends ChatState {
  final MessagesDataEntity messagesData;

  ChatMessagesSuccess({required this.messagesData});
}

class ChatMessagesError extends ChatState {
  final String message;

  ChatMessagesError({required this.message});
}

//send message
class SendMessageLoading extends ChatState {}

class SendMessageSuccess extends ChatState {
  final String message;

  SendMessageSuccess({required this.message});
}

class SendMessageError extends ChatState {
  final String message;

  SendMessageError({required this.message});
}

//unread chats
class UnreadChatsLoading extends ChatState {}

class UnreadChatsSuccess extends ChatState {
  final num unreadCount;

  UnreadChatsSuccess({required this.unreadCount});
}

class UnreadChatsError extends ChatState {
  final String message;

  UnreadChatsError({required this.message});
}

//chat rooms
class ChatRoomsLoading extends ChatState {}

class ChatRoomsSuccess extends ChatState {
  final List<ChatRoomEntity> chatRooms;

  ChatRoomsSuccess({required this.chatRooms});
}

class ChatRoomsError extends ChatState {
  final String message;

  ChatRoomsError({required this.message});
}
