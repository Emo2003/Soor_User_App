import 'package:soor_app/features/chat/domain/entities/chat_models/pagination_entity.dart';

class PaginationModel extends PaginationEntity {
  PaginationModel({
    required super.currentPage,
    required super.perPage,
    required super.total,
  });

  factory PaginationModel.fromJson(Map<String, dynamic> json) {
    return PaginationModel(
      currentPage: json['current_page'] ?? 1,
      perPage: json['per_page'] ?? 20,
      total: json['total'] ?? 0,
    );
  }
}
