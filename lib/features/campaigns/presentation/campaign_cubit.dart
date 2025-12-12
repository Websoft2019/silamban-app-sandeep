import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:scoring_game/features/campaigns/domain/usecases/get_campaigns_usecase.dart';
import 'package:scoring_game/features/campaigns/domain/entities/campaign.dart';

part 'campaign_state.dart';
part 'campaign_cubit.freezed.dart';

class CampaignCubit extends Cubit<CampaignState> {
  CampaignCubit(this._getCampaignsUseCase)
      : super(const CampaignState.initial());

  final GetCampaignsUseCase _getCampaignsUseCase;

  Future<void> loadCampaigns() async {
    emit(const CampaignState.loading());
    try {
      final campaigns = await _getCampaignsUseCase();
      emit(CampaignState.loaded(campaigns));
    } catch (e) {
      emit(CampaignState.error(e.toString()));
    }
  }
}
