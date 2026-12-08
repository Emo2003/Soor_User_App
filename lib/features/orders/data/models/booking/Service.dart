import 'package:soor_app/features/orders/domain/entities/service_entity.dart';

class Service extends ServiceEntity {
  Service({
    super.id,
    super.title,
    super.description,
    super.price,
    super.isActive,
    super.order,
  });

  Service.fromJson(dynamic json) {
    id = json['id'];
    title = json['title'];
    description = json['description'];
    price = json['price'];
    isActive = json['is_active'];
    order = json['order'];
  }
  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = id;
    map['title'] = title;
    map['description'] = description;
    map['price'] = price;
    map['is_active'] = isActive;
    map['order'] = order;
    return map;
  }
}
