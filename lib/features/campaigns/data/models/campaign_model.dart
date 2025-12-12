// ignore_for_file: invalid_annotation_target

import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:scoring_game/features/campaigns/domain/entities/campaign.dart';

part 'campaign_model.freezed.dart';
part 'campaign_model.g.dart';

String _string(dynamic value) => value?.toString() ?? '';

@freezed
class CampaignModel with _$CampaignModel {
  const factory CampaignModel({
    @JsonKey(fromJson: _string) @Default('') String title,
    @JsonKey(fromJson: _string) @Default('') String type,
    @JsonKey(fromJson: _string) @Default('') String venue,
    @JsonKey(fromJson: _string) @Default('') String time,
    @JsonKey(fromJson: _string) @Default('') String banner,
    @JsonKey(fromJson: _string) @Default('') String id,
    @JsonKey(fromJson: _string) @Default('') String date,
  }) = _CampaignModel;

  factory CampaignModel.fromJson(Map<String, dynamic> json) =>
      _$CampaignModelFromJson(json);
}

extension CampaignModelX on CampaignModel {
  Campaign toDomain() => Campaign(
        title: title,
        type: type,
        venue: venue,
        time: time,
        banner: banner,
        id: id,
        date: date,
      );
}
