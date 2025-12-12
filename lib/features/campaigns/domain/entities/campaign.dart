// ignore_for_file: invalid_annotation_target

import 'package:freezed_annotation/freezed_annotation.dart';

part 'campaign.freezed.dart';
part 'campaign.g.dart';

String _string(dynamic value) => value?.toString() ?? '';

@freezed
class Campaign with _$Campaign {
  const factory Campaign({
    @JsonKey(fromJson: _string) @Default('') String title,
    @JsonKey(fromJson: _string) @Default('') String type,
    @JsonKey(fromJson: _string) @Default('') String venue,
    @JsonKey(fromJson: _string) @Default('') String time,
    @JsonKey(fromJson: _string) @Default('') String banner,
    @JsonKey(fromJson: _string) @Default('') String id,
    @JsonKey(fromJson: _string) @Default('') String date,
  }) = _Campaign;

  factory Campaign.fromJson(Map<String, dynamic> json) =>
      _$CampaignFromJson(json);
}
