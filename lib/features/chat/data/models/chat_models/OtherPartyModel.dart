
import '../../../domain/entities/chat_models/other_part_entity.dart';

class OtherPartyModel extends OtherPartyEntity {
  OtherPartyModel({
    required super.id,
    required super.name,
    required super.roleName,
  });

  factory OtherPartyModel.fromJson(Map<String, dynamic> json) {
    return OtherPartyModel(
      id: json['id'] ?? 0,
      name: json['name'] ?? '',
      roleName: json['role_name'] ?? '',
    );
  }
}