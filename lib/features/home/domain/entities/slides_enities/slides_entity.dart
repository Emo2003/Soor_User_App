class SlidesEntity {
  int? id;
  String? title;
  String? description;
  String? buttonText;
  String? image;
  String? thumbnail;
  int? order;
  String? targetAudience;
  String? actionType;
  String? actionDestination;
  int? serviceId;
  dynamic service;
  int? viewsCount;
  int? clicksCount;

  SlidesEntity({
    this.id,
    this.title,
    this.description,
    this.buttonText,
    this.image,
    this.thumbnail,
    this.order,
    this.targetAudience,
    this.actionType,
    this.actionDestination,
    this.serviceId,
    this.service,
    this.viewsCount,
    this.clicksCount,
  });
}