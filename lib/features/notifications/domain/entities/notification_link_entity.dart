class NotificationLinkEntity {
  final String? url;
  final String label;
  final int? page;
  final bool active;

  NotificationLinkEntity({
    this.url,
    required this.label,
    this.page,
    required this.active,
  });
}