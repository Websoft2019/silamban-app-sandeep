import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:scoring_game/features/auth/presentation/pages/login_page.dart';
import 'package:scoring_game/features/campaigns/presentation/pages/campaign_list_page.dart';
import 'package:scoring_game/features/campaign_detail/presentation/pages/campaign_detail_page.dart';
import 'package:scoring_game/features/players/presentation/pages/player_list_page.dart';
import 'package:scoring_game/features/score/presentation/pages/score_page.dart';

import '../../features/campaigns/domain/entities/campaign.dart';
import '../../features/campaign_detail/domain/entities/group.dart';
import '../../features/players/domain/entities/player.dart';

GoRouter buildRouter() {
  return GoRouter(
    initialLocation: '/',
    routes: [
      GoRoute(
        path: '/',
        builder: (context, state) => const LoginPage(),
      ),
      GoRoute(
        path: '/campaigns',
        builder: (context, state) => const CampaignListPage(),
      ),
      GoRoute(
        path: '/campaign/:id',
        builder: (context, state) {
          final campaignId = state.pathParameters['id'] ?? '';
          return CampaignDetailPage(campaignId: campaignId);
        },
      ),
      GoRoute(
        path: '/campaign/:campaignId/group/:groupId',
        builder: (context, state) {
          final groupId = state.pathParameters['groupId'] ?? '';
          final campaignId = state.pathParameters['campaignId'] ?? '';
          return PlayerListPage(
            groupId: groupId,
            campaignId: campaignId,
          );
        },
      ),
      GoRoute(
        path: '/score',
        builder: (context, state) {
          final extra = state.extra as Map<String, dynamic>?;
          final player = extra?['player'] as Player?;
          final group = extra?['group'] as Group?;
          final campaign = extra?['campaign'] as Campaign?;
          if (player == null || group == null || campaign == null) {
            return const Scaffold(
              body: Center(child: Text("Missing score data")),
            );
          }
          return ScorePage(
            player: player,
            group: group,
            campaign: campaign,
          );
        },
      ),
    ],
  );
}
