import 'chat_room_entity.dart';
import 'pagination_entity.dart';

class ChatDataEntity {
  final List<ChatRoomEntity> chats;
  final PaginationEntity pagination;

  ChatDataEntity({required this.chats, required this.pagination});
}
