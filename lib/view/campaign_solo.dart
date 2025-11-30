import 'package:flutter/material.dart';
import 'package:scoring_game/helpers/functions.dart';
import 'package:scoring_game/model/Group/group_model.dart';
import 'package:scoring_game/utils.dart';
import 'package:scoring_game/view/all_campaign.dart';
import 'package:scoring_game/view/players_list.dart';

class Campaign_Solo_UI extends StatefulWidget {
  final String campaignId;

  const Campaign_Solo_UI({super.key, required this.campaignId});

  @override
  State<Campaign_Solo_UI> createState() => _Campaign_Solo_UIState();
}

class _Campaign_Solo_UIState extends State<Campaign_Solo_UI> {
  late Future<Map<String, dynamic>> _fetchData;

  @override
  void initState() {
    super.initState();
    _fetchData = fetchSoloCampaign(widget.campaignId);
  }

  Future<void> _refreshData() async {
    setState(() {
      _fetchData = fetchSoloCampaign(widget.campaignId);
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
            child: FutureBuilder(
              future: _fetchData,
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(
                    child: CircularProgressIndicator(),
                  );
                } else if (snapshot.hasError) {
                  return Center(
                    child: Text("Error: ${snapshot.error}"),
                  );
                } else {
                  Map campaign = snapshot.data!['data']['campaign'];
                  List<Group> groups =
                      (snapshot.data!['data']['groups'] as List<dynamic>)
                          .map((e) => e as Map<String, dynamic>)
                          .toList()
                          .map((e) => Group.fromJson(e))
                          .toList();
                  return Column(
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
                                    builder: (context) => const Campaign_UI(),
                                  ),
                                );
                              },
                              icon: const Icon(Icons.arrow_back_ios,
                                  color: TextColor.primaryColor, size: 40),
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
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    const Text(
                                      "Tournaments Details",
                                      style: TextStyle(
                                        decoration: TextDecoration.underline,
                                        decorationThickness: 2,
                                        decorationColor: AppColor.primaryColor,
                                        color: AppColor.primaryColor,
                                        fontSize: 18,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    const SizedBox(height: 8),
                                    Text(
                                      campaign['title'],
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
                                          size: 24,
                                          color: TextColor.primaryColor,
                                        ),
                                        const SizedBox(width: 3),
                                        Text(
                                          "Venue: ${campaign['venue']}",
                                          style: const TextStyle(
                                            color: TextColor.primaryColor,
                                            fontSize: 15,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                        const SizedBox(width: 15),
                                        const Icon(
                                          Icons.lock_clock,
                                          size: 20,
                                          color: TextColor.primaryColor,
                                        ),
                                        const SizedBox(width: 3),
                                        Text(
                                          "Time: ${campaign['time']}",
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
                              "List of Categories",
                              style: TextStyle(
                                color: TextColor.primaryColor,
                                fontWeight: FontWeight.bold,
                                fontSize: 22,
                              ),
                            ),
                            const SizedBox(height: 15),
                            ListView.builder(
                              shrinkWrap: true,
                              physics: const NeverScrollableScrollPhysics(),
                              itemCount: groups.length,
                              itemBuilder: (context, index) {
                                return Container(
                                  margin:
                                      const EdgeInsets.symmetric(vertical: 8),
                                  padding: const EdgeInsets.all(8),
                                  decoration: BoxDecoration(
                                    color: TextColor.primaryColor,
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                  child: SoloRow(
                                    groups[index],
                                    size,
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
                }
              },
            ),
          ),
        ),
      ),
    );
  }

  Widget SoloRow(Group soloCampaign, Size size) {
    return ListTile(
      trailing: const Icon(Icons.arrow_forward_ios),
      title: Row(
        children: [
          Text(
            "${soloCampaign.name}  -  ",
            style: const TextStyle(fontSize: 18),
          ),
          const SizedBox(width: 5),
          Text(
            soloCampaign.type,
            style: TextStyle(
              fontSize: 18,
              color: Color.fromARGB(255, 29, 46, 173),
              // color: soloCampaign.type.toLowerCase() == 'double'
              //     ? Colors.red
              //     : Colors.green,
            ),
          ),
        ],
      ),
      subtitle: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            soloCampaign.noofplayer.toString(),
            style: const TextStyle(
              fontSize: 16,
              color: Color.fromARGB(255, 29, 46, 173),
            ),
          ),
          const SizedBox(height: 7),
          Container(
            height: 27,
            width: 70,
            decoration: BoxDecoration(
              color: AppColor.primaryColor,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Center(
              child: Text(
                soloCampaign.game_status.toLowerCase(),
                style: const TextStyle(
                  color: TextColor.primaryColor,
                  fontSize: 14,
                ),
              ),
            ),
          ),
        ],
      ),
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => Player_UI(
              groupId: soloCampaign.id,
            ),
          ),
        );
      },
    );
  }
  // Widget SoloRow(Group soloCampaign, Size size) {
  //   return ListTile(
  //     trailing: const Icon(Icons.arrow_forward_ios),
  //     title: Row(
  //       children: [
  //         Text(
  //           "${soloCampaign.name}  -  ",
  //           style: const TextStyle(fontSize: 18),
  //         ),
  //         const SizedBox(width: 5),
  //         Text(
  //           soloCampaign.type,
  //           style: const TextStyle(fontSize: 18),
  //         ),
  //       ],
  //     ),
  //     subtitle: Column(
  //       crossAxisAlignment: CrossAxisAlignment.start,
  //       children: [
  //         Text(
  //           soloCampaign.noofplayer.toString(),
  //           style: const TextStyle(
  //             fontSize: 16,
  //             color: Color.fromARGB(255, 29, 46, 173),
  //           ),
  //         ),
  //         const SizedBox(height: 7),
  //         Container(
  //           height: 27,
  //           width: 70,
  //           decoration: BoxDecoration(
  //             color: AppColor.primaryColor,
  //             borderRadius: BorderRadius.circular(8),
  //           ),
  //           child: Center(
  //             child: Text(
  //               soloCampaign.game_status.toLowerCase(),
  //               style: const TextStyle(
  //                 color: TextColor.primaryColor,
  //                 fontSize: 14,
  //               ),
  //             ),
  //           ),
  //         ),
  //       ],
  //     ),
  //     onTap: () {
  //       Navigator.push(
  //         context,
  //         MaterialPageRoute(
  //           builder: (context) => Player_UI(
  //             groupId: soloCampaign.id,
  //           ),
  //         ),
  //       );
  //     },
  //   );
  // }
}
