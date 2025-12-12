import 'package:scoring_game/features/campaigns/domain/entities/campaign.dart';

abstract class CampaignRepository {
  Future<List<Campaign>> fetchAll();
}
