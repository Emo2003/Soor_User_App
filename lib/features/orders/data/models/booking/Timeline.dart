import 'package:soor_app/features/orders/domain/entities/timeline_entity.dart';

class Timeline extends TimelineEntity {
  Timeline({super.key, super.title, super.timestamp, super.completed});

  Timeline.fromJson(dynamic json) {
    key = json['key'];
    title = json['title'];
    timestamp = json['timestamp'];
    completed = json['completed'];
  }
  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['key'] = key;
    map['title'] = title;
    map['timestamp'] = timestamp;
    map['completed'] = completed;
    return map;
  }
}
