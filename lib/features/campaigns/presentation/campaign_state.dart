part of 'campaign_cubit.dart';

@freezed
class CampaignState with _$CampaignState {
  const factory CampaignState.initial() = _Initial;
  const factory CampaignState.loading() = _Loading;
  const factory CampaignState.loaded(List<Campaign> campaigns) = _Loaded;
  const factory CampaignState.error(String message) = _Error;
}
