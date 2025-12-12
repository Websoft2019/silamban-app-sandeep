import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:scoring_game/core/di/service_locator.dart';
import 'package:scoring_game/features/players/presentation/players_cubit.dart';
import 'package:scoring_game/utils.dart';

class PlayerListPage extends StatefulWidget {
  final String groupId;
  final String campaignId;
  const PlayerListPage(
      {super.key, required this.groupId, required this.campaignId});

  @override
  State<PlayerListPage> createState() => _PlayerListPageState();
}

class _PlayerListPageState extends State<PlayerListPage> {
  @override
  Widget build(BuildContext context) {
    var size = MediaQuery.of(context).size;
    return BlocProvider(
      create: (_) => sl<PlayersCubit>()..load(widget.groupId),
      child: Scaffold(
        backgroundColor: AppColor.primaryColor,
        body: BlocBuilder<PlayersCubit, PlayersState>(
          builder: (context, state) {
            return state.when(
              initial: () => const Center(child: CircularProgressIndicator()),
              loading: () => const Center(child: CircularProgressIndicator()),
              error: (message) => Center(child: Text("Error: $message")),
              loaded: (campaign, group, players) => RefreshIndicator(
                onRefresh: () async {
                  await context.read<PlayersCubit>().load(widget.groupId);
                },
                child: SingleChildScrollView(
                  physics: const AlwaysScrollableScrollPhysics(),
                  child: SafeArea(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Padding(
                          padding: const EdgeInsets.fromLTRB(20, 25, 8, 8),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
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
                              Image.asset(
                                "assets/new_logo.png",
                                width: 100,
                                height: 100,
                                fit: BoxFit.contain,
                              ),
                              const SizedBox(width: 40),
                            ],
                          ),
                        ),
                        const SizedBox(height: 2),
                        const Divider(
                          color: Colors.grey,
                          thickness: 0.8,
                        ),
                        const SizedBox(height: 12),
                        Padding(
                          padding: const EdgeInsets.fromLTRB(50, 8, 8, 8),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.start,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Container(
                                width: size.width,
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
                                      color:
                                          Colors.black.withValues(alpha: 0.3),
                                      blurRadius: 14,
                                      offset: const Offset(0, 8),
                                    ),
                                  ],
                                ),
                                child: Padding(
                                  padding: const EdgeInsets.all(12.0),
                                  child: Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          const Text(
                                            "Tournaments Details",
                                            style: TextStyle(
                                              decoration:
                                                  TextDecoration.underline,
                                              decorationThickness: 2,
                                              decorationColor:
                                                  AppColor.secondaryColor,
                                              color: AppColor.primaryColor,
                                              fontSize: 18,
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                          const SizedBox(height: 8),
                                          Text(
                                            campaign.title,
                                            style: const TextStyle(
                                              color: TextColor.primaryColor,
                                              fontSize: 16,
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                          const SizedBox(height: 8),
                                          Row(
                                            children: [
                                              const Icon(
                                                Icons.place_outlined,
                                                size: 15,
                                                color: AppColor.accentTeal,
                                              ),
                                              const SizedBox(width: 3),
                                              Text(
                                                campaign.venue,
                                                style: const TextStyle(
                                                  color: TextColor.primaryColor,
                                                  fontSize: 15,
                                                  fontWeight: FontWeight.bold,
                                                ),
                                              ),
                                              const SizedBox(width: 10),
                                              const Icon(
                                                Icons.lock_clock,
                                                size: 15,
                                                color: AppColor.accentTeal,
                                              ),
                                              const SizedBox(width: 3),
                                              Text(
                                                campaign.time,
                                                style: const TextStyle(
                                                  color: TextColor.primaryColor,
                                                  fontSize: 15,
                                                  fontWeight: FontWeight.bold,
                                                ),
                                              ),
                                            ],
                                          ),
                                        ],
                                      ),
                                      Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          const Text(
                                            "Categories Details",
                                            style: TextStyle(
                                              decoration:
                                                  TextDecoration.underline,
                                              decorationThickness: 2,
                                              decorationColor:
                                                  AppColor.secondaryColor,
                                              color: AppColor.primaryColor,
                                              fontSize: 18,
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                          const SizedBox(height: 8),
                                          Text(
                                            group.name,
                                            style: const TextStyle(
                                              color: TextColor.primaryColor,
                                              fontSize: 15,
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                          const SizedBox(height: 8),
                                          Text(
                                            group.type,
                                            style: const TextStyle(
                                              color: TextColor.primaryColor,
                                              fontSize: 15,
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                              const SizedBox(height: 20),
                              const Text(
                                "List of Players",
                                style: TextStyle(
                                    color: TextColor.primaryColor,
                                    fontSize: 22,
                                    fontWeight: FontWeight.bold,
                                    letterSpacing: 0.3),
                              ),
                              const SizedBox(height: 15),
                              ListView.builder(
                                shrinkWrap: true,
                                physics: const NeverScrollableScrollPhysics(),
                                itemCount: players.length,
                                itemBuilder: (context, index) {
                                  Color playerColor = Colors.white;
                                  if (group.type == 'double') {
                                    playerColor = players[index].color == 'red'
                                        ? Colors.red
                                        : Colors.blue;
                                  }

                                  return Container(
                                    margin:
                                        const EdgeInsets.symmetric(vertical: 8),
                                    padding: const EdgeInsets.all(8),
                                    decoration: BoxDecoration(
                                      color: playerColor,
                                      borderRadius: BorderRadius.circular(12),
                                      boxShadow: [
                                        BoxShadow(
                                          color: Colors.black
                                              .withValues(alpha: 0.2),
                                          blurRadius: 10,
                                          offset: const Offset(0, 6),
                                        ),
                                      ],
                                    ),
                                    child: ListTile(
                                      title: Text(
                                        players[index].name,
                                        style: const TextStyle(
                                            fontSize: 18,
                                            color: Colors.black,
                                            fontWeight: FontWeight.w700),
                                      ),
                                      subtitle: Text(
                                        "${players[index].age.toString()} -  ${players[index].gender}",
                                        style: const TextStyle(
                                            fontSize: 16,
                                            color: Colors.black87,
                                            fontWeight: FontWeight.w500),
                                      ),
                                      trailing:
                                          const Icon(Icons.arrow_forward_ios),
                                      leading: const CircleAvatar(
                                        backgroundColor: TextColor.primaryColor,
                                        radius: 22,
                                        backgroundImage:
                                            AssetImage("assets/player.png"),
                                      ),
                                      onTap: () {
                                        context.push('/score', extra: {
                                          "player": players[index],
                                          "group": group,
                                          "campaign": campaign,
                                        });
                                      },
                                    ),
                                  );
                                },
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 15),
                      ],
                    ),
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
