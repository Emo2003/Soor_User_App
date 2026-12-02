import 'slides_entity.dart';

class HomeSlidesEntity {
  bool? status;
  String? message;
  List<SlidesEntity>? slidesData;

  HomeSlidesEntity({
    this.status,
    this.message,
    this.slidesData,
  });
}