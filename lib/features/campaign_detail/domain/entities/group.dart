// ignore_for_file: invalid_annotation_target

import 'package:freezed_annotation/freezed_annotation.dart';

part 'group.freezed.dart';
part 'group.g.dart';

String _string(dynamic value) => value?.toString() ?? '';

@freezed
class Group with _$Group {
  const factory Group({
    @JsonKey(fromJson: _string) @Default('') String name,
    @JsonKey(fromJson: _string) @Default('') String type,
    @JsonKey(name: 'noofplayer', fromJson: _string)
    @Default('')
    String noOfPlayer,
    @JsonKey(name: 'game_status', fromJson: _string)
    @Default('')
    String gameStatus,
    @JsonKey(fromJson: _string) @Default('') String id,
  }) = _Group;

  factory Group.fromJson(Map<String, dynamic> json) => _$GroupFromJson(json);
}
