import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:scoring_game/features/campaign_detail/domain/entities/campaign_detail.dart';
import 'package:scoring_game/features/campaign_detail/domain/entities/group.dart';
import 'package:scoring_game/features/campaign_detail/domain/usecases/get_campaign_detail_usecase.dart';
import 'package:scoring_game/features/campaigns/domain/entities/campaign.dart';

part 'campaign_detail_state.dart';
part 'campaign_detail_cubit.freezed.dart';

class CampaignDetailCubit extends Cubit<CampaignDetailState> {
  CampaignDetailCubit(this._getCampaignDetailUseCase)
      : super(const CampaignDetailState.initial());

  final GetCampaignDetailUseCase _getCampaignDetailUseCase;

  Future<void> load(String campaignId) async {
    emit(const CampaignDetailState.loading());
    try {
      final CampaignDetail result = await _getCampaignDetailUseCase(campaignId);
      emit(CampaignDetailState.loaded(
        campaign: result.campaign,
        groups: result.groups,
      ));
    } catch (e) {
      emit(CampaignDetailState.error(e.toString()));
    }
  }
}
