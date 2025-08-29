import 'package:pocketbase/pocketbase.dart';
import 'package:json_annotation/json_annotation.dart';

import 'base_model.dart';

part 'user.g.dart';

@JsonSerializable()
class User extends BaseModel {
  User({
    super.id = '',
    super.collectionId = '',
    super.collectionName = '',
    super.created,
    super.updated,
    required this.email,
    required this.name,
    required this.emailVisibility,
    required this.verified,
    required this.avatar,
    required this.phone,
  });
  final String email;
  final String name;
  final bool emailVisibility;
  final bool verified;
  final String avatar;
  final String phone;

  factory User.fromRecord(RecordModel record) => User.fromJson(record.toJson());

  /// Connect the generated [_$UserFromJson] function to the `fromJson` factory.
  factory User.fromJson(Map<String, dynamic> json) => _$UserFromJson(json);

  /// Connect the generated [_$UserToJson] function to the `toJson` method.
  @override
  Map<String, dynamic> toJson() => _$UserToJson(this);
}
