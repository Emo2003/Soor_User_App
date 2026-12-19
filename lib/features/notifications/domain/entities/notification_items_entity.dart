class NotificationItemsEntity {
  final int id;
  final String type;
  final String title;
  final String name;
  final String details;
  final int? bookingId;
  final int? withId;
  final String actionDestination;
  final String? urlLink;
  final String? img;
  final bool isRead;
  final DateTime? sentAt;
  final DateTime? createdAt;

  NotificationItemsEntity({
    required this.id,
    required this.type,
    required this.title,
    required this.name,
    required this.details,
    this.bookingId,
    this.withId,
    required this.actionDestination,
    this.urlLink,
    this.img,
    required this.isRead,
    this.sentAt,
    this.createdAt,
  });
}