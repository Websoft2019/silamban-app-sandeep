// ignore_for_file: invalid_annotation_target

import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:scoring_game/features/players/domain/entities/player.dart';

part 'player_model.freezed.dart';
part 'player_model.g.dart';

String _string(dynamic value) => value?.toString() ?? '';
String? _nullableString(dynamic value) => value?.toString();
int _toInt(dynamic value) => int.tryParse(value?.toString() ?? '') ?? 0;

@freezed
class PlayerModel with _$PlayerModel {
  const factory PlayerModel({
    @JsonKey(fromJson: _string) @Default('') String name,
    @JsonKey(fromJson: _toInt) @Default(0) int age,
    @JsonKey(fromJson: _string) @Default('') String type,
    @JsonKey(fromJson: _string) @Default('') String id,
    @JsonKey(fromJson: _string) @Default('') String status,
    @JsonKey(fromJson: _string) @Default('') String gender,
    @JsonKey(fromJson: _nullableString) String? color,
    @JsonKey(fromJson: _toInt) @Default(0) int round,
  }) = _PlayerModel;

  factory PlayerModel.fromJson(Map<String, dynamic> json) =>
      _$PlayerModelFromJson(json);
}

extension PlayerModelX on PlayerModel {
  Player toDomain() => Player(
        name: name,
        age: age,
        type: type,
        id: id,
        status: status,
        gender: gender,
        color: color,
        round: round,
      );
}
