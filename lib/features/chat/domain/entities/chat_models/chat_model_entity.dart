import 'chat_data_entity.dart';

class ChatModelEntity {
  final bool status;
  final String message;
  final ChatDataEntity data;

  ChatModelEntity({
    required this.status,
    required this.message,
    required this.data,
  });
}
