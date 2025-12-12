import 'package:scoring_game/features/campaign_detail/domain/entities/campaign_detail.dart';

abstract class CampaignDetailRepository {
  Future<CampaignDetail> fetchDetail(String id);
}
