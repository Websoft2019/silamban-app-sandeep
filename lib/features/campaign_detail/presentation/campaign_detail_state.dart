part of 'campaign_detail_cubit.dart';

@freezed
class CampaignDetailState with _$CampaignDetailState {
  const factory CampaignDetailState.initial() = _Initial;
  const factory CampaignDetailState.loading() = _Loading;
  const factory CampaignDetailState.loaded({
    required Campaign campaign,
    required List<Group> groups,
  }) = _Loaded;
  const factory CampaignDetailState.error(String message) = _Error;
}
