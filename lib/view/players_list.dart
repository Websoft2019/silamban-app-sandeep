import 'package:flutter/material.dart';
import 'package:scoring_game/helpers/functions.dart';
import 'package:scoring_game/model/All_Campaign/all_campaign_model.dart';
import 'package:scoring_game/model/Group/group_model.dart';
import 'package:scoring_game/model/Score/playerorscore_model.dart';
import 'package:scoring_game/utils.dart';
import 'package:scoring_game/view/campaign_solo.dart';
import 'package:scoring_game/view/solo_score.dart';

class Player_UI extends StatefulWidget {
  final String groupId;
  const Player_UI({super.key, required this.groupId});

  @override
  State<Player_UI> createState() => _Player_UIState();
}

class _Player_UIState extends State<Player_UI> {
  late Future<Map<String, dynamic>> _playersFuture;

  @override
  void initState() {
    super.initState();
    _playersFuture = fetchPlayers(widget.groupId);
  }

  Future<void> _refreshData() async {
    setState(() {
      _playersFuture = fetchPlayers(widget.groupId);
    });
  }

  @override
  Widget build(BuildContext context) {
    var size = MediaQuery.of(context).size;
    return Scaffold(
      backgroundColor: AppColor.primaryColor,
      body: RefreshIndicator(
        onRefresh: _refreshData,
        child: SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          child: SafeArea(
            child: FutureBuilder<Map<String, dynamic>>(
              future: _playersFuture,
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(child: CircularProgressIndicator());
                } else if (snapshot.hasError) {
                  return Center(child: Text("Error: ${snapshot.error}"));
                } else if (snapshot.hasData) {
                  Group group = Group.fromJson(snapshot.data!['data']['group']);
                  Campaign campaign =
                      Campaign.fromJson(snapshot.data!['data']['campaign']);
                  List<Player> players = (snapshot.data!['data']['players']
                          as List<dynamic>)
                      .map((e) => Player.fromJson(e as Map<String, dynamic>))
                      .toList();
                  return Column(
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
                                Navigator.pop(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) =>
                                        const Campaign_Solo_UI(
                                      campaignId: '1',
                                    ),
                                  ),
                                );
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
                                borderRadius: BorderRadius.circular(10),
                                color: AppColor.secondaryColor,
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
                                                AppColor.primaryColor,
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
                                            fontSize: 15,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                        const SizedBox(height: 8),
                                        Row(
                                          children: [
                                            const Icon(
                                              Icons.place_outlined,
                                              size: 15,
                                              color: TextColor.primaryColor,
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
                                              color: TextColor.primaryColor,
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
                                                AppColor.primaryColor,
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
                                  fontWeight: FontWeight.bold),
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
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                  child: ListTile(
                                    title: Text(
                                      players[index].name,
                                      style: const TextStyle(
                                          fontSize: 18, color: Colors.black),
                                    ),
                                    subtitle: Text(
                                      "${players[index].age.toString()} -  ${players[index].gender}",
                                      style: const TextStyle(
                                          fontSize: 16, color: Colors.black),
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
                                      Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                          builder: (context) => Solo_Score_UI(
                                            player: players[index],
                                            group: group,
                                            campaign: campaign,
                                          ),
                                        ),
                                      );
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
                  );
                } else {
                  return const Center(child: CircularProgressIndicator());
                }
              },
            ),
          ),
        ),
      ),
    );
  }
}
