import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:scoring_game/features/score/domain/usecases/finish_usecase.dart';
import 'package:scoring_game/features/score/domain/usecases/get_score_usecase.dart';
import 'package:scoring_game/features/score/domain/usecases/send_card_usecase.dart';
import 'package:scoring_game/features/score/domain/usecases/update_score_usecase.dart';

part 'score_state.dart';
part 'score_cubit.freezed.dart';

class ScoreCubit extends Cubit<ScoreState> {
  ScoreCubit({
    required GetScoreUseCase getScoreUseCase,
    required UpdateScoreUseCase updateScoreUseCase,
    required SendCardUseCase sendCardUseCase,
    required FinishUseCase finishUseCase,
  })  : _getScoreUseCase = getScoreUseCase,
        _updateScoreUseCase = updateScoreUseCase,
        _sendCardUseCase = sendCardUseCase,
        _finishUseCase = finishUseCase,
        super(const ScoreState.initial());

  final GetScoreUseCase _getScoreUseCase;
  final UpdateScoreUseCase _updateScoreUseCase;
  final SendCardUseCase _sendCardUseCase;
  final FinishUseCase _finishUseCase;

  Future<void> load(String playerId, String groupId) async {
    emit(const ScoreState.loading());
    try {
      final result =
          await _getScoreUseCase(playerId: playerId, groupId: groupId);
      emit(ScoreState.loaded(
        score: result.$1,
        judgeType: result.$2,
      ));
    } catch (e) {
      emit(ScoreState.error(e.toString()));
    }
  }

  Future<void> changeScore({
    required String playerId,
    required String groupId,
    required bool add,
  }) async {
    final current = state;
    double currentScore = 0;
    String judgeType = '';
    current.maybeWhen(
      loaded: (score, jt, updating, carding, finishing, error) {
        currentScore = score;
        judgeType = jt;
      },
      orElse: () {},
    );
    emit(ScoreState.loaded(
      score: currentScore,
      judgeType: judgeType,
      isUpdating: true,
    ));
    try {
      final newScore = await _updateScoreUseCase(
          playerId: playerId, groupId: groupId, add: add);
      emit(ScoreState.loaded(
        score: newScore ?? (currentScore + (add ? 1 : -1)),
        judgeType: judgeType,
      ));
    } catch (e) {
      emit(ScoreState.loaded(
        score: currentScore,
        judgeType: judgeType,
        errorMessage: e.toString(),
      ));
    }
  }

  Future<void> sendCard({
    required String playerId,
    required String groupId,
    required String cardType,
  }) async {
    final current = state;
    double currentScore = 0;
    String judgeType = '';
    current.maybeWhen(
      loaded: (score, jt, updating, carding, finishing, error) {
        currentScore = score;
        judgeType = jt;
      },
      orElse: () {},
    );
    emit(ScoreState.loaded(
      score: currentScore,
      judgeType: judgeType,
      isSubmittingCard: true,
    ));
    try {
      await _sendCardUseCase(
          playerId: playerId, groupId: groupId, cardType: cardType);
      emit(ScoreState.loaded(
        score: currentScore,
        judgeType: judgeType,
      ));
    } catch (e) {
      emit(ScoreState.loaded(
        score: currentScore,
        judgeType: judgeType,
        errorMessage: e.toString(),
      ));
    }
  }

  Future<void> finish({
    required String playerId,
    required String groupId,
  }) async {
    final current = state;
    double currentScore = 0;
    String judgeType = '';
    current.maybeWhen(
      loaded: (score, jt, updating, carding, finishing, error) {
        currentScore = score;
        judgeType = jt;
      },
      orElse: () {},
    );
    emit(ScoreState.loaded(
      score: currentScore,
      judgeType: judgeType,
      isFinishing: true,
    ));
    try {
      final ok = await _finishUseCase(playerId: playerId, groupId: groupId);
      if (ok) {
        emit(ScoreState.loaded(
          score: currentScore,
          judgeType: judgeType,
        ));
      } else {
        emit(ScoreState.loaded(
          score: currentScore,
          judgeType: judgeType,
          errorMessage: "Game is not ready to finish.",
        ));
      }
    } catch (e) {
      emit(ScoreState.loaded(
        score: currentScore,
        judgeType: judgeType,
        errorMessage: e.toString(),
      ));
    }
  }
}
