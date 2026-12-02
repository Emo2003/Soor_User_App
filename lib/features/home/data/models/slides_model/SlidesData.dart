import '../../../domain/entities/slides_enities/slides_entity.dart';

class SlidesData extends SlidesEntity {
  SlidesData({
    super.id,
    super.title,
    super.description,
    super.buttonText,
    super.image,
    super.thumbnail,
    super.order,
    super.targetAudience,
    super.actionType,
    super.actionDestination,
    super.serviceId,
    super.service,
    super.viewsCount,
    super.clicksCount,
  });

  SlidesData.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    title = json['title'];
    description = json['description'];
    buttonText = json['button_text'];
    image = json['image'];
    thumbnail = json['thumbnail'];
    order = json['order'];
    targetAudience = json['target_audience'];
    actionType = json['action_type'];
    actionDestination = json['action_destination'];
    serviceId = json['service_id'];
    service = json['service'];
    viewsCount = json['views_count'];
    clicksCount = json['clicks_count'];
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'button_text': buttonText,
      'image': image,
      'thumbnail': thumbnail,
      'order': order,
      'target_audience': targetAudience,
      'action_type': actionType,
      'action_destination': actionDestination,
      'service_id': serviceId,
      'service': service,
      'views_count': viewsCount,
      'clicks_count': clicksCount,
    };
  }
}