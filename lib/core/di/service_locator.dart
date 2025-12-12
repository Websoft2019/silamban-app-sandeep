import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';
import 'package:scoring_game/core/network/dio_client.dart';
import 'package:scoring_game/features/auth/data/auth_repository.dart';
import 'package:scoring_game/features/auth/data/datasources/auth_remote_data_source.dart';
import 'package:scoring_game/features/auth/domain/repositories/auth_repository.dart';
import 'package:scoring_game/features/auth/domain/usecases/login_usecase.dart';
import 'package:scoring_game/features/auth/domain/usecases/logout_usecase.dart';
import 'package:scoring_game/features/auth/domain/usecases/restore_session_usecase.dart';
import 'package:scoring_game/features/auth/presentation/auth_cubit.dart';
import 'package:scoring_game/features/campaigns/data/campaign_repository.dart';
import 'package:scoring_game/features/campaigns/data/datasources/campaign_remote_data_source.dart';
import 'package:scoring_game/features/campaigns/domain/repositories/campaign_repository.dart';
import 'package:scoring_game/features/campaigns/domain/usecases/get_campaigns_usecase.dart';
import 'package:scoring_game/features/campaigns/presentation/campaign_cubit.dart';
import 'package:scoring_game/features/campaign_detail/data/campaign_detail_repository.dart';
import 'package:scoring_game/features/campaign_detail/data/datasources/campaign_detail_remote_data_source.dart';
import 'package:scoring_game/features/campaign_detail/domain/repositories/campaign_detail_repository.dart';
import 'package:scoring_game/features/campaign_detail/domain/usecases/get_campaign_detail_usecase.dart';
import 'package:scoring_game/features/campaign_detail/presentation/campaign_detail_cubit.dart';
import 'package:scoring_game/features/players/data/players_repository.dart';
import 'package:scoring_game/features/players/data/datasources/players_remote_data_source.dart';
import 'package:scoring_game/features/players/domain/repositories/players_repository.dart';
import 'package:scoring_game/features/players/domain/usecases/get_players_usecase.dart';
import 'package:scoring_game/features/players/presentation/players_cubit.dart';
import 'package:scoring_game/features/score/data/score_repository.dart';
import 'package:scoring_game/features/score/data/datasources/score_remote_data_source.dart';
import 'package:scoring_game/features/score/domain/repositories/score_repository.dart';
import 'package:scoring_game/features/score/domain/usecases/finish_usecase.dart';
import 'package:scoring_game/features/score/domain/usecases/get_score_usecase.dart';
import 'package:scoring_game/features/score/domain/usecases/send_card_usecase.dart';
import 'package:scoring_game/features/score/domain/usecases/update_score_usecase.dart';
import 'package:scoring_game/features/score/presentation/score_cubit.dart';

final sl = GetIt.instance;

Future<void> setupLocator() async {
  // Network
  sl.registerLazySingleton<Dio>(() => buildDioClient());

  // Auth
  sl.registerLazySingleton<AuthRemoteDataSource>(
      () => AuthRemoteDataSourceImpl(sl()));
  sl.registerLazySingleton<AuthRepository>(() => AuthRepositoryImpl(sl()));
  sl.registerLazySingleton<LoginUseCase>(() => LoginUseCase(sl()));
  sl.registerLazySingleton<RestoreSessionUseCase>(
      () => RestoreSessionUseCase(sl()));
  sl.registerLazySingleton<LogoutUseCase>(() => LogoutUseCase(sl()));
  sl.registerFactory<AuthCubit>(() => AuthCubit(
        loginUseCase: sl(),
        restoreSessionUseCase: sl(),
        logoutUseCase: sl(),
      ));

  // Campaigns
  sl.registerLazySingleton<CampaignRemoteDataSource>(
      () => CampaignRemoteDataSourceImpl(sl()));
  sl.registerLazySingleton<CampaignRepository>(
      () => CampaignRepositoryImpl(sl()));
  sl.registerLazySingleton<GetCampaignsUseCase>(
      () => GetCampaignsUseCase(sl()));
  sl.registerFactory<CampaignCubit>(() => CampaignCubit(sl()));

  // Campaign detail
  sl.registerLazySingleton<CampaignDetailRemoteDataSource>(
      () => CampaignDetailRemoteDataSourceImpl(sl()));
  sl.registerLazySingleton<CampaignDetailRepository>(
      () => CampaignDetailRepositoryImpl(sl()));
  sl.registerLazySingleton<GetCampaignDetailUseCase>(
      () => GetCampaignDetailUseCase(sl()));
  sl.registerFactory<CampaignDetailCubit>(() => CampaignDetailCubit(sl()));

  // Players
  sl.registerLazySingleton<PlayersRemoteDataSource>(
      () => PlayersRemoteDataSourceImpl(sl()));
  sl.registerLazySingleton<PlayersRepository>(
      () => PlayersRepositoryImpl(sl()));
  sl.registerLazySingleton<GetPlayersUseCase>(() => GetPlayersUseCase(sl()));
  sl.registerFactory<PlayersCubit>(() => PlayersCubit(sl()));

  // Score
  sl.registerLazySingleton<ScoreRemoteDataSource>(
      () => ScoreRemoteDataSourceImpl(sl()));
  sl.registerLazySingleton<ScoreRepository>(() => ScoreRepositoryImpl(sl()));
  sl.registerLazySingleton<GetScoreUseCase>(() => GetScoreUseCase(sl()));
  sl.registerLazySingleton<UpdateScoreUseCase>(() => UpdateScoreUseCase(sl()));
  sl.registerLazySingleton<SendCardUseCase>(() => SendCardUseCase(sl()));
  sl.registerLazySingleton<FinishUseCase>(() => FinishUseCase(sl()));
  sl.registerFactory<ScoreCubit>(() => ScoreCubit(
        getScoreUseCase: sl(),
        updateScoreUseCase: sl(),
        sendCardUseCase: sl(),
        finishUseCase: sl(),
      ));
}
