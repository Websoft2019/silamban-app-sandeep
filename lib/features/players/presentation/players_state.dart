part of 'players_cubit.dart';

@freezed
class PlayersState with _$PlayersState {
  const factory PlayersState.initial() = _Initial;
  const factory PlayersState.loading() = _Loading;
  const factory PlayersState.loaded({
    required Campaign campaign,
    required Group group,
    required List<Player> players,
  }) = _Loaded;
  const factory PlayersState.error(String message) = _Error;
}
