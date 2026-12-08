class ServiceEntity {
  num? id;
  String? title;
  dynamic description;
  num? price;
  bool? isActive;
  num? order;

  ServiceEntity({
    this.id,
    this.title,
    this.description,
    this.price,
    this.isActive,
    this.order,
  });
}
