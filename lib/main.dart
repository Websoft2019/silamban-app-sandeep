import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:scoring_game/core/di/service_locator.dart';
import 'package:scoring_game/core/router/app_router.dart';
import 'package:scoring_game/features/auth/presentation/auth_cubit.dart';
import 'package:scoring_game/features/campaigns/presentation/campaign_cubit.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await setupLocator();
  SharedPreferences prefs = await SharedPreferences.getInstance();
  final router = buildRouter();
  runApp(MyApp(prefs: prefs, router: router));
}

class MyApp extends StatelessWidget {
  final SharedPreferences prefs;
  final GoRouter router;

  const MyApp({required this.prefs, required this.router, super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<AuthCubit>(create: (_) => sl<AuthCubit>()),
        BlocProvider<CampaignCubit>(
            create: (_) => sl<CampaignCubit>()..loadCampaigns()),
      ],
      child: MaterialApp.router(
        debugShowCheckedModeBanner: false,
        title: 'Silambaam',
        routerConfig: router,
      ),
    );
  }
}
