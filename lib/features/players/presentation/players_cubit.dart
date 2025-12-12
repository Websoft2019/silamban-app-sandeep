import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:scoring_game/features/campaigns/domain/entities/campaign.dart';
import 'package:scoring_game/features/campaign_detail/domain/entities/group.dart';
import 'package:scoring_game/features/players/domain/entities/player.dart';
import 'package:scoring_game/features/players/domain/usecases/get_players_usecase.dart';

part 'players_state.dart';
part 'players_cubit.freezed.dart';

class PlayersCubit extends Cubit<PlayersState> {
  PlayersCubit(this._getPlayersUseCase) : super(const PlayersState.initial());

  final GetPlayersUseCase _getPlayersUseCase;

  Future<void> load(String groupId) async {
    emit(const PlayersState.loading());
    try {
      final result = await _getPlayersUseCase(groupId);
      emit(PlayersState.loaded(
        campaign: result.$1,
        group: result.$2,
        players: result.$3,
      ));
    } catch (e) {
      emit(PlayersState.error(e.toString()));
    }
  }
}
