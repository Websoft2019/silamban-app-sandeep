import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:scoring_game/features/campaigns/domain/entities/campaign.dart';
import 'package:scoring_game/features/campaign_detail/domain/entities/group.dart';

part 'campaign_detail.freezed.dart';

@freezed
class CampaignDetail with _$CampaignDetail {
  const factory CampaignDetail({
    required Campaign campaign,
    required List<Group> groups,
  }) = _CampaignDetail;
}
