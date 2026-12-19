import '../../domain/entities/notification_link_entity.dart';

class NotificationLink extends NotificationLinkEntity {
  NotificationLink({
    super.url,
    required super.label,
    super.page,
    required super.active,
  });

  factory NotificationLink.fromJson(Map<String, dynamic> json) {
    return NotificationLink(
      url: json['url']?.toString(),
      label: json['label']?.toString() ?? '',
      page: json['page'] is int
          ? json['page']
          : int.tryParse(json['page']?.toString() ?? ''),
      active: json['active'] == true || json['active']?.toString() == '1',
    );
  }

  Map<String, dynamic> toJson() {
    return {'url': url, 'label': label, 'page': page, 'active': active};
  }
}
