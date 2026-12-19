import 'rooms_entity.dart';

class DataEntity {
  final num? totalUnreadCount;
  final List<RoomsEntity>? rooms;

  DataEntity({this.totalUnreadCount, this.rooms});
}
