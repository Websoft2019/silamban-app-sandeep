import 'package:scoring_game/features/campaign_detail/domain/entities/campaign_detail.dart';
import 'package:scoring_game/features/campaign_detail/domain/repositories/campaign_detail_repository.dart';

class GetCampaignDetailUseCase {
  final CampaignDetailRepository _repository;
  GetCampaignDetailUseCase(this._repository);

  Future<CampaignDetail> call(String id) {
    return _repository.fetchDetail(id);
  }
}
