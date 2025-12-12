import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';
import 'package:scoring_game/core/di/service_locator.dart';
import 'package:scoring_game/features/auth/presentation/auth_cubit.dart';
import 'package:scoring_game/features/campaign_detail/domain/entities/group.dart';
import 'package:scoring_game/features/campaigns/domain/entities/campaign.dart';
import 'package:scoring_game/features/players/domain/entities/player.dart';
import 'package:scoring_game/features/score/presentation/score_cubit.dart';
import 'package:scoring_game/utils.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ScorePage extends StatelessWidget {
  final Player player;
  final Group group;
  final Campaign campaign;

  const ScorePage({
    super.key,
    required this.player,
    required this.campaign,
    required this.group,
  });

  void _showSnack(BuildContext context, String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final Color playerColor = group.type == 'double'
        ? (player.color == 'red' ? Colors.red : Colors.blue)
        : Colors.white;

    return BlocProvider(
      create: (_) => sl<ScoreCubit>()..load(player.id, group.id),
      child: BlocConsumer<ScoreCubit, ScoreState>(
        listener: (context, state) {
          state.maybeWhen(
            loaded: (_, __, ___, ____, _____, error) {
              if (error != null) {
                _showSnack(context, error);
              }
            },
            error: (message) => _showSnack(context, message),
            orElse: () {},
          );
        },
        builder: (context, state) {
          return state.maybeWhen(
            loading: () => const Scaffold(
              backgroundColor: AppColor.primaryColor,
              body: Center(child: CircularProgressIndicator()),
            ),
            loaded: (score, judgeType, isUpdating, isSubmittingCard,
                isFinishing, errorMessage) {
              final scoreCubit = context.read<ScoreCubit>();
              final bool isBusy = isUpdating || isSubmittingCard;
              return Scaffold(
                backgroundColor: AppColor.primaryColor,
                body: SingleChildScrollView(
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(10, 45, 10, 10),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        IconButton(
                          onPressed: () {
                            Navigator.pop(context);
                          },
                          icon: const Icon(
                            Icons.arrow_back_ios,
                            color: TextColor.primaryColor,
                            size: 40,
                          ),
                        ),
                        const SizedBox(height: 20),
                        Padding(
                          padding: const EdgeInsets.fromLTRB(50, 8, 8, 8),
                          child: Container(
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(14),
                              gradient: const LinearGradient(
                                colors: [
                                  AppColor.surface,
                                  AppColor.primaryColor,
                                ],
                                begin: Alignment.topLeft,
                                end: Alignment.bottomRight,
                              ),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withValues(alpha: 0.3),
                                  blurRadius: 14,
                                  offset: const Offset(0, 8),
                                ),
                              ],
                            ),
                            child: Padding(
                              padding: const EdgeInsets.all(12.0),
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Row(
                                    children: [
                                      const CircleAvatar(
                                        backgroundColor: TextColor.primaryColor,
                                        radius: 22,
                                        backgroundImage:
                                            AssetImage("assets/player.png"),
                                      ),
                                      const SizedBox(width: 15),
                                      Column(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          RichText(
                                            text: TextSpan(
                                              children: [
                                                const TextSpan(
                                                  text: 'Name : ',
                                                  style: TextStyle(
                                                    fontWeight: FontWeight.bold,
                                                    fontSize: 15,
                                                    color:
                                                        TextColor.primaryColor,
                                                  ),
                                                ),
                                                TextSpan(
                                                  text: player.name,
                                                  style: const TextStyle(
                                                    fontSize: 14,
                                                    color:
                                                        TextColor.primaryColor,
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                          RichText(
                                            text: TextSpan(
                                              children: [
                                                const TextSpan(
                                                  text: 'Age : ',
                                                  style: TextStyle(
                                                    fontWeight: FontWeight.bold,
                                                    fontSize: 15,
                                                    color:
                                                        TextColor.primaryColor,
                                                  ),
                                                ),
                                                TextSpan(
                                                  text: player.age.toString(),
                                                  style: const TextStyle(
                                                    fontSize: 14,
                                                    color:
                                                        TextColor.primaryColor,
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                          RichText(
                                            text: TextSpan(
                                              children: [
                                                const TextSpan(
                                                  text: 'Type : ',
                                                  style: TextStyle(
                                                    fontWeight: FontWeight.bold,
                                                    fontSize: 15,
                                                    color:
                                                        TextColor.primaryColor,
                                                  ),
                                                ),
                                                TextSpan(
                                                  text: group.type,
                                                  style: const TextStyle(
                                                    fontSize: 14,
                                                    color:
                                                        TextColor.primaryColor,
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                  Column(
                                    crossAxisAlignment: CrossAxisAlignment.end,
                                    children: [
                                      const Text(
                                        "Judge",
                                        style: TextStyle(
                                          fontSize: 15,
                                          color: AppColor.secondaryColor,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                      BlocBuilder<AuthCubit, AuthState>(
                                        builder: (context, state) {
                                          final email = state.maybeWhen(
                                              authenticated: (user) =>
                                                  user.email,
                                              orElse: () => "");
                                          final name = state.maybeWhen(
                                              authenticated: (user) =>
                                                  user.name,
                                              orElse: () => "");
                                          return Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.end,
                                            children: [
                                              Text(
                                                email,
                                                style: const TextStyle(
                                                  fontSize: 14,
                                                  color: TextColor.primaryColor,
                                                ),
                                              ),
                                              Text(
                                                name,
                                                style: const TextStyle(
                                                  fontSize: 14,
                                                  color: TextColor.primaryColor,
                                                ),
                                              ),
                                            ],
                                          );
                                        },
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                        if (errorMessage != null) ...[
                          const SizedBox(height: 12),
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 50),
                            child: Container(
                              width: double.infinity,
                              decoration: BoxDecoration(
                                color: Colors.red.shade100,
                                borderRadius: BorderRadius.circular(8),
                              ),
                              padding: const EdgeInsets.all(12),
                              child: Text(
                                errorMessage,
                                style: const TextStyle(
                                  color: Colors.black,
                                ),
                              ),
                            ),
                          ),
                        ],
                        const SizedBox(height: 30),
                        Padding(
                          padding: const EdgeInsets.fromLTRB(50, 8, 8, 8),
                          child: DottedBorder(
                            color: AppColor.accentTeal,
                            strokeWidth: 1,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Padding(
                                  padding:
                                      const EdgeInsets.fromLTRB(20, 20, 20, 5),
                                  child: Text(
                                    judgeType == 'senior'
                                        ? "Drop Stick and out of court"
                                        : "Power,Speed,Balance,Focus",
                                    style: const TextStyle(
                                      color: TextColor.primaryColor,
                                      fontSize: 20,
                                      fontWeight: FontWeight.bold,
                                      letterSpacing: 0.4,
                                    ),
                                  ),
                                ),
                                Padding(
                                  padding: const EdgeInsets.all(8.0),
                                  child: Padding(
                                    padding: const EdgeInsets.fromLTRB(
                                        20, 20, 20, 8),
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        Row(
                                          children: [
                                            Container(
                                              height: 40,
                                              width: 40,
                                              decoration: BoxDecoration(
                                                color: playerColor,
                                                border: Border.all(
                                                  color: TextColor.primaryColor,
                                                  width: 1,
                                                ),
                                              ),
                                            ),
                                            const SizedBox(width: 10),
                                            if (group.type == 'double')
                                              Text(
                                                "Round : ${player.round}",
                                                style: const TextStyle(
                                                  fontSize: 25,
                                                  fontWeight: FontWeight.bold,
                                                  color: TextColor.primaryColor,
                                                ),
                                              ),
                                          ],
                                        ),
                                        Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                          children: [
                                            GestureDetector(
                                              onTap: isBusy
                                                  ? null
                                                  : () => scoreCubit.sendCard(
                                                      playerId: player.id,
                                                      groupId: group.id,
                                                      cardType: "Yellow 1"),
                                              child: Container(
                                                padding:
                                                    const EdgeInsets.symmetric(
                                                        horizontal: 12),
                                                height: 40,
                                                decoration: BoxDecoration(
                                                  color: Colors.yellow,
                                                  border: Border.all(
                                                    color:
                                                        TextColor.primaryColor,
                                                    width: 1,
                                                  ),
                                                ),
                                                child: const Center(
                                                  child: Text(
                                                    "Yellow 1",
                                                    style: TextStyle(
                                                      color: Colors.black,
                                                      fontSize: 15,
                                                      fontWeight:
                                                          FontWeight.bold,
                                                    ),
                                                  ),
                                                ),
                                              ),
                                            ),
                                            const SizedBox(width: 10),
                                            GestureDetector(
                                              onTap: isBusy
                                                  ? null
                                                  : () => scoreCubit.sendCard(
                                                      playerId: player.id,
                                                      groupId: group.id,
                                                      cardType: "Yellow 2"),
                                              child: Container(
                                                padding:
                                                    const EdgeInsets.symmetric(
                                                        horizontal: 12),
                                                height: 40,
                                                decoration: BoxDecoration(
                                                  color: Colors.yellow,
                                                  border: Border.all(
                                                    color:
                                                        TextColor.primaryColor,
                                                    width: 1,
                                                  ),
                                                ),
                                                child: const Center(
                                                  child: Text(
                                                    "Yellow 2",
                                                    style: TextStyle(
                                                      color: Colors.black,
                                                      fontSize: 15,
                                                      fontWeight:
                                                          FontWeight.bold,
                                                    ),
                                                  ),
                                                ),
                                              ),
                                            ),
                                            const SizedBox(width: 10),
                                            GestureDetector(
                                              onTap: isBusy
                                                  ? null
                                                  : () => scoreCubit.sendCard(
                                                      playerId: player.id,
                                                      groupId: group.id,
                                                      cardType: "Red"),
                                              child: Container(
                                                padding:
                                                    const EdgeInsets.symmetric(
                                                        horizontal: 12),
                                                height: 40,
                                                decoration: BoxDecoration(
                                                  color: Colors.red,
                                                  border: Border.all(
                                                    color:
                                                        TextColor.primaryColor,
                                                    width: 1,
                                                  ),
                                                ),
                                                child: const Center(
                                                  child: Text(
                                                    "Red",
                                                    style: TextStyle(
                                                      color: Colors.black,
                                                      fontSize: 15,
                                                      fontWeight:
                                                          FontWeight.bold,
                                                    ),
                                                  ),
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                                SizedBox(
                                  height: 400,
                                  width: double.infinity,
                                  child: Center(
                                    child: Container(
                                      decoration: BoxDecoration(
                                        gradient: const LinearGradient(
                                          colors: [
                                            AppColor.surface,
                                            AppColor.primaryColor,
                                          ],
                                          begin: Alignment.topLeft,
                                          end: Alignment.bottomRight,
                                        ),
                                        borderRadius: BorderRadius.circular(12),
                                        border: Border.all(
                                          color: AppColor.accentTeal,
                                          width: 1,
                                        ),
                                        boxShadow: [
                                          BoxShadow(
                                            color: Colors.black
                                                .withValues(alpha: 0.25),
                                            blurRadius: 12,
                                            offset: const Offset(0, 8),
                                          ),
                                        ],
                                      ),
                                      height: 300,
                                      width: MediaQuery.of(context).size.width *
                                          0.8,
                                      child: Stack(
                                        children: [
                                          Positioned.fill(
                                            child: Row(
                                              mainAxisAlignment:
                                                  MainAxisAlignment
                                                      .spaceBetween,
                                              children: [
                                                GestureDetector(
                                                  onTap: isUpdating
                                                      ? null
                                                      : () => scoreCubit
                                                          .changeScore(
                                                              playerId:
                                                                  player.id,
                                                              groupId: group.id,
                                                              add: false),
                                                  child: Container(
                                                    color:
                                                        AppColor.secondaryColor,
                                                    width:
                                                        MediaQuery.of(context)
                                                                .size
                                                                .width *
                                                            0.3,
                                                    child: Center(
                                                      child: Container(
                                                        height: 30,
                                                        width: MediaQuery.of(
                                                                    context)
                                                                .size
                                                                .width *
                                                            0.15,
                                                        color: Colors.black,
                                                      ),
                                                    ),
                                                  ),
                                                ),
                                                Text(
                                                  score.toStringAsFixed(2),
                                                  style: const TextStyle(
                                                    fontWeight: FontWeight.bold,
                                                    color:
                                                        TextColor.primaryColor,
                                                    fontSize: 40,
                                                  ),
                                                ),
                                                GestureDetector(
                                                  onTap: isUpdating
                                                      ? null
                                                      : () => scoreCubit
                                                          .changeScore(
                                                              playerId:
                                                                  player.id,
                                                              groupId: group.id,
                                                              add: true),
                                                  child: Container(
                                                    color:
                                                        AppColor.secondaryColor,
                                                    width:
                                                        MediaQuery.of(context)
                                                                .size
                                                                .width *
                                                            0.3,
                                                    child: Center(
                                                      child: Text(
                                                        "+",
                                                        textAlign:
                                                            TextAlign.center,
                                                        style: TextStyle(
                                                          color: AppColor
                                                              .primaryColor,
                                                          fontWeight:
                                                              FontWeight.bold,
                                                          fontSize: MediaQuery.of(
                                                                      context)
                                                                  .size
                                                                  .width *
                                                              0.18,
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                          if (isUpdating)
                                            Align(
                                              alignment: Alignment.bottomCenter,
                                              child: Transform.translate(
                                                offset: const Offset(0, 6),
                                                child: LoadingAnimationWidget
                                                    .staggeredDotsWave(
                                                  color: Colors.grey,
                                                  size: MediaQuery.of(context)
                                                          .size
                                                          .width *
                                                      0.05,
                                                ),
                                              ),
                                            ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        Align(
                          alignment: Alignment.bottomRight,
                          child: ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: AppColor.secondaryColor,
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 24, vertical: 12),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(14),
                              ),
                            ),
                            onPressed: isFinishing
                                ? null
                                : () {
                                    final parentContext = context;
                                    showDialog(
                                      context: parentContext,
                                      builder: (BuildContext dialogContext) =>
                                          AlertDialog(
                                        title: const Text('Finish Game'),
                                        content: const Text(
                                            "Are you sure you want to finish?"),
                                        actions: [
                                          TextButton(
                                            onPressed: () {
                                              Navigator.pop(dialogContext);
                                              scoreCubit.finish(
                                                  playerId: player.id,
                                                  groupId: group.id);
                                            },
                                            child: const Text('Yes'),
                                          ),
                                          TextButton(
                                            onPressed: () =>
                                                Navigator.pop(dialogContext),
                                            child: const Text('No'),
                                          ),
                                        ],
                                      ),
                                    );
                                  },
                            child: !isFinishing
                                ? const Text(
                                    "Finish",
                                    style: TextStyle(
                                      fontSize: 20,
                                      color: Colors.white,
                                    ),
                                  )
                                : const CupertinoActivityIndicator(
                                    color: Colors.white,
                                  ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              );
            },
            orElse: () => const Scaffold(
              backgroundColor: AppColor.primaryColor,
              body: Center(child: CircularProgressIndicator()),
            ),
          );
        },
      ),
    );
  }
}
