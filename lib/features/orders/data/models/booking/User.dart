import 'package:soor_app/features/orders/domain/entities/user_entity.dart';

class User extends UserEntity {
  User({super.id, super.name, super.phone});

  User.fromJson(dynamic json) {
    id = json['id'];
    name = json['name'];
    phone = json['phone'];
  }
  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = id;
    map['name'] = name;
    map['phone'] = phone;
    return map;
  }
}
