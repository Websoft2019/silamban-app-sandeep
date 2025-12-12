import 'package:scoring_game/features/campaigns/domain/entities/campaign.dart';
import 'package:scoring_game/features/campaigns/domain/repositories/campaign_repository.dart';

class GetCampaignsUseCase {
  final CampaignRepository _repository;
  GetCampaignsUseCase(this._repository);

  Future<List<Campaign>> call() {
    return _repository.fetchAll();
  }
}
