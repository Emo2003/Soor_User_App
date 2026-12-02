import '../../../domain/entities/slides_enities/home_slide_entity.dart';
import 'SlidesData.dart';

class SlidesModel extends HomeSlidesEntity {
  SlidesModel({super.status, super.message, super.slidesData});

  SlidesModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    message = json['message'];

    final data = json['data'];
    if (data != null && data['data'] != null) {
      slidesData = (data['data'] as List)
          .map((e) => SlidesData.fromJson(e))
          .toList();
    }
  }

  Map<String, dynamic> toJson() {
    return {
      'status': status,
      'message': message,
      'data': {
        'data': slidesData?.map((e) => (e as SlidesData).toJson()).toList(),
      },
    };
  }
}
