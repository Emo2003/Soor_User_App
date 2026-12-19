import 'Data.dart';

import 'package:soor_app/features/chat/domain/entities/start_chat_model/start_model_entity.dart';

class StartModel extends StartModelEntity {
  StartModel({super.status, super.message, super.data});

  StartModel.fromJson(dynamic json)
    : super(
        status: json['status'],
        message: json['message'],
        data: json['data'] != null ? Data.fromJson(json['data']) : null,
      );

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['status'] = status;
    map['message'] = message;
    if (data != null) {
      map['data'] = {
        'id': data?.id,
        'booking_id': data?.bookingId,
        'user_id': data?.userId,
        'guard_id': data?.guardId,
      };
    }
    return map;
  }
}
