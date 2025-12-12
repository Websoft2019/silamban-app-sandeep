// ignore_for_file: invalid_annotation_target

import 'package:freezed_annotation/freezed_annotation.dart';

part 'player.freezed.dart';
part 'player.g.dart';

String _string(dynamic value) => value?.toString() ?? '';
String? _nullableString(dynamic value) => value?.toString();
int _toInt(dynamic value) => int.tryParse(value?.toString() ?? '') ?? 0;

@freezed
class Player with _$Player {
  const factory Player({
    @JsonKey(fromJson: _string) @Default('') String name,
    @JsonKey(fromJson: _toInt) @Default(0) int age,
    @JsonKey(fromJson: _string) @Default('') String type,
    @JsonKey(fromJson: _string) @Default('') String id,
    @JsonKey(fromJson: _string) @Default('') String status,
    @JsonKey(fromJson: _string) @Default('') String gender,
    @JsonKey(fromJson: _nullableString) String? color,
    @JsonKey(fromJson: _toInt) @Default(0) int round,
  }) = _Player;

  factory Player.fromJson(Map<String, dynamic> json) => _$PlayerFromJson(json);
}
