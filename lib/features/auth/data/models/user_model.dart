// ignore_for_file: invalid_annotation_target

import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:scoring_game/features/auth/domain/entities/user.dart';

part 'user_model.freezed.dart';
part 'user_model.g.dart';

String _string(dynamic value) => value?.toString() ?? '';
String? _nullableString(dynamic value) => value?.toString();

@freezed
class UserModel with _$UserModel {
  const factory UserModel({
    @JsonKey(fromJson: _string) @Default('') String id,
    @JsonKey(fromJson: _string) @Default('') String name,
    @JsonKey(fromJson: _string) @Default('') String email,
    @JsonKey(
      name: 'email_verified_at',
      fromJson: _nullableString,
    )
    String? emailVerifiedAt,
    @JsonKey(fromJson: _string) @Default('') String role,
    @JsonKey(fromJson: _string) @Default('') String status,
  }) = _UserModel;

  factory UserModel.fromJson(Map<String, dynamic> json) =>
      _$UserModelFromJson(json);
}

extension UserModelX on UserModel {
  User toDomain() => User(
        id: id,
        name: name,
        email: email,
        emailVerifiedAt: emailVerifiedAt,
        role: role,
        status: status,
      );
}
