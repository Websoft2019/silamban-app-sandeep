// ignore_for_file: invalid_annotation_target

import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:scoring_game/features/campaign_detail/domain/entities/group.dart';

part 'group_model.freezed.dart';
part 'group_model.g.dart';

String _string(dynamic value) => value?.toString() ?? '';

@freezed
class GroupModel with _$GroupModel {
  const factory GroupModel({
    @JsonKey(fromJson: _string) @Default('') String name,
    @JsonKey(fromJson: _string) @Default('') String type,
    @JsonKey(name: 'noofplayer', fromJson: _string)
    @Default('')
    String noOfPlayer,
    @JsonKey(name: 'game_status', fromJson: _string)
    @Default('')
    String gameStatus,
    @JsonKey(fromJson: _string) @Default('') String id,
  }) = _GroupModel;

  factory GroupModel.fromJson(Map<String, dynamic> json) =>
      _$GroupModelFromJson(json);
}

extension GroupModelX on GroupModel {
  Group toDomain() => Group(
        name: name,
        id: id,
        type: type,
        noOfPlayer: noOfPlayer,
        gameStatus: gameStatus,
      );
}
