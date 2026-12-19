import 'messages_data_entity.dart';

class ChatMessagesEntity {
  final bool? status;
  final String? message;
  final MessagesDataEntity? data;

  ChatMessagesEntity({this.status, this.message, this.data});
}
