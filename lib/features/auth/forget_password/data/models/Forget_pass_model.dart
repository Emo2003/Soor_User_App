import 'package:soor_app/features/auth/forget_password/data/models/Data.dart';

import '../../domain/entities/forget_pass_entity.dart';


class ForgetPassModel  extends ForgetPassEntity {
  ForgetPassModel({
      super.status,
      super.message,
      super.data,});

  ForgetPassModel.fromJson(dynamic json) {
    status = json['status'];
    message = json['message'];
    data = json['data'] != null ? Data.fromJson(json['data']) : null;
  }

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['status'] = status;
    map['message'] = message;
    if (data != null) {
      map['data'] = data?.toJson();
    }
    return map;
  }

}