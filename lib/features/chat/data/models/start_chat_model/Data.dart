import 'package:soor_app/features/chat/domain/entities/start_chat_model/data_entity.dart';

class Data extends DataEntity {
  Data({super.id, super.bookingId, super.userId, super.guardId});

  Data.fromJson(dynamic json)
    : super(
        id: json['id'],
        bookingId: json['booking_id'],
        userId: json['user_id'],
        guardId: json['guard_id'],
      );

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = id;
    map['booking_id'] = bookingId;
    map['user_id'] = userId;
    map['guard_id'] = guardId;
    return map;
  }
}
