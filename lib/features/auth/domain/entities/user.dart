// ignore_for_file: invalid_annotation_target

import 'package:freezed_annotation/freezed_annotation.dart';

part 'user.freezed.dart';
part 'user.g.dart';

String _string(dynamic value) => value?.toString() ?? '';
String? _nullableString(dynamic value) => value?.toString();

@freezed
class User with _$User {
  const factory User({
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
  }) = _User;

  factory User.fromJson(Map<String, dynamic> json) => _$UserFromJson(json);
}
