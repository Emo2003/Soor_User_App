class ChatMessageEntity {
  final int? id;
  final int? roomId;
  final int? senderId;
  final bool? isMine;
  final String? message;
  final String? messageType;
  final String? readAt;
  final String? createdAt;

  ChatMessageEntity({
    this.id,
    this.roomId,
    this.senderId,
    this.isMine,
    this.message,
    this.messageType,
    this.readAt,
    this.createdAt,
  });
}
