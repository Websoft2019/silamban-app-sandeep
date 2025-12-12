part of 'score_cubit.dart';

@freezed
class ScoreState with _$ScoreState {
  const factory ScoreState.initial() = _Initial;
  const factory ScoreState.loading() = _Loading;
  const factory ScoreState.loaded({
    required double score,
    required String judgeType,
    @Default(false) bool isUpdating,
    @Default(false) bool isSubmittingCard,
    @Default(false) bool isFinishing,
    String? errorMessage,
  }) = _Loaded;
  const factory ScoreState.error(String message) = _Error;
}
