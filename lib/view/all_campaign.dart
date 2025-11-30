// import 'package:flutter/material.dart';
// import 'package:provider/provider.dart';
// import 'package:scoring_game/model/All_Campaign/all_campaign_model.dart';
// import 'package:scoring_game/model/All_Campaign/all_campaign_provider.dart';
// import 'package:scoring_game/providers/auth_provider.dart';
// import 'package:scoring_game/utils.dart';
// import 'package:scoring_game/view/campaign_solo.dart';
// import 'package:scoring_game/view/login_screen.dart';

// class Campaign_UI extends StatefulWidget {
//   const Campaign_UI({super.key});

//   @override
//   State<Campaign_UI> createState() => _Campaign_UIState();
// }

// class _Campaign_UIState extends State<Campaign_UI> {
//   bool _isDrawerOpen = false;
//   bool _isContainerOpen = false;

//   void _toggleDrawer(BuildContext context) {
//     setState(() {
//       _isDrawerOpen = !_isDrawerOpen;
//     });
//     if (_isDrawerOpen) {
//       Scaffold.of(context).openDrawer();
//     } else {
//       Scaffold.of(context).openEndDrawer();
//     }
//   }

//   void _toggleDropdown() {
//     setState(() {
//       _isContainerOpen = !_isContainerOpen;
//     });
//   }

//   @override
//   Widget build(BuildContext context) {
//     var size = MediaQuery.of(context).size;
//     return Builder(
//       builder: (BuildContext context) {
//         return Scaffold(
//           backgroundColor: AppColor.primaryColor,
//           drawer: Drawer(
//             child: Container(
//               color: TextColor.primaryColor,
//               child: ListView(
//                 padding: EdgeInsets.zero,
//                 children: [
//                   const DrawerHeader(
//                     decoration: BoxDecoration(
//                       color: Colors.transparent,
//                     ),
//                     child: Text(''),
//                   ),
//                   ListTile(
//                     title: const Text('Dashboard'),
//                     onTap: () {},
//                   ),
//                   ListTile(
//                     title: const Text('Group'),
//                     onTap: () {},
//                   ),
//                   ListTile(
//                     title: const Text('Profile'),
//                     onTap: () {},
//                   ),
//                 ],
//               ),
//             ),
//           ),
//           body: SafeArea(
//             child: SingleChildScrollView(
//               child: Consumer2<CampaignProvider, AuthProvider>(
//                 builder: (context, campaignProvider, authProvider, _) {
//                   if (campaignProvider.campaign.isEmpty) {
//                     campaignProvider.fetchCampaign();
//                     return const Center(
//                       child: CircularProgressIndicator(),
//                     );
//                   } else {
//                     return Column(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: [
//                         Padding(
//                           padding: const EdgeInsets.fromLTRB(20, 25, 20, 8),
//                           child: Row(
//                             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                             children: [
//                               IconButton(
//                                 onPressed: () => _toggleDrawer(context),
//                                 icon: const Icon(
//                                   Icons.menu,
//                                   size: 40,
//                                   color: TextColor.primaryColor,
//                                 ),
//                               ),
//                               Center(
//                                 child: Image.asset(
//                                   alignment: Alignment.center,
//                                   "assets/new_logo.png",
//                                   width: 100,
//                                   height: 100,
//                                   fit: BoxFit.contain,
//                                 ),
//                               ),
//                               GestureDetector(
//                                 onTap: _toggleDropdown,
//                                 child: Column(
//                                   children: [
//                                     Container(
//                                       padding: const EdgeInsets.symmetric(
//                                           horizontal: 10, vertical: 5),
//                                       decoration: BoxDecoration(
//                                         borderRadius: BorderRadius.circular(8),
//                                       ),
//                                       child: Row(
//                                         children: [
//                                           const Icon(Icons.person,
//                                               size: 20,
//                                               color: TextColor.primaryColor),
//                                           const SizedBox(width: 5),
//                                           Text(
//                                             authProvider.userSession!.email,
//                                             style: TextStyle(
//                                               color: TextColor.primaryColor,
//                                               fontSize: 14,
//                                             ),
//                                           ),
//                                           Icon(
//                                             _isContainerOpen
//                                                 ? Icons.arrow_drop_up
//                                                 : Icons.arrow_drop_down,
//                                             size: 20,
//                                             color: TextColor.primaryColor,
//                                           ),
//                                         ],
//                                       ),
//                                     ),
//                                     const SizedBox(
//                                       height: 15,
//                                     ),
//                                     if (_isContainerOpen)
//                                       GestureDetector(
//                                         onTap: () {
//                                           Navigator.pushReplacement(
//                                             context,
//                                             MaterialPageRoute(
//                                               builder: (context) =>
//                                                LoginPage(),
//                                             ),
//                                           );
//                                           // Navigator.pop(context);
//                                         },
//                                         child: Container(
//                                           decoration: BoxDecoration(
//                                               color: AppColor.secondaryColor,
//                                               borderRadius:
//                                                   BorderRadius.circular(5)),
//                                           height: 30,
//                                           width: 60,
//                                           child: const Center(
//                                             child: Text(
//                                               'Log Out',
//                                               style: TextStyle(
//                                                 color: TextColor.primaryColor,
//                                               ),
//                                             ),
//                                           ),
//                                         ),
//                                       ),
//                                   ],
//                                 ),
//                               ),
//                             ],
//                           ),
//                         ),
//                         const SizedBox(height: 2),
//                         const Divider(
//                           color: Colors.grey,
//                           thickness: 0.8,
//                         ),
//                         const SizedBox(height: 12),
//                         Padding(
//                           padding: const EdgeInsets.fromLTRB(50, 8, 8, 8),
//                           child: Column(
//                             mainAxisAlignment: MainAxisAlignment.start,
//                             crossAxisAlignment: CrossAxisAlignment.start,
//                             children: [
//                               const Text(
//                                 "All Campaigns",
//                                 style: TextStyle(
//                                     color: TextColor.primaryColor,
//                                     fontSize: 30,
//                                     fontWeight: FontWeight.bold),
//                               ),
//                               const SizedBox(height: 5),
//                               const SizedBox(height: 15),
//                               ListView.builder(
//                                 shrinkWrap: true,
//                                 physics: const NeverScrollableScrollPhysics(),
//                                 itemCount: campaignProvider.campaign.length,
//                                 itemBuilder: (context, index) {
//                                   return Container(
//                                     margin:
//                                         const EdgeInsets.symmetric(vertical: 8),
//                                     padding: const EdgeInsets.all(8),
//                                     decoration: BoxDecoration(
//                                       color: TextColor.primaryColor,
//                                       borderRadius: BorderRadius.circular(10),
//                                     ),
//                                     child: campaignTile(
//                                         campaignProvider.campaign[index], size),
//                                   );
//                                 },
//                               ),
//                             ],
//                           ),
//                         ),
//                       ],
//                     );
//                   }
//                 },
//               ),
//             ),
//           ),
//         );
//       },
//     );
//   }

//   Widget campaignTile(Campaign campaign, Size size) {
//     return ListTile(
//       // leading: Image.asset(campaign.banner),
//       leading: Image.asset("assets/new_logo.png"),
//       trailing: const Icon(Icons.arrow_forward_ios),
//       title: Text(
//         campaign.title,
//         style: const TextStyle(fontSize: 19),
//       ),
//       subtitle: Row(
//         children: [
//           const Icon(
//             Icons.place_outlined,
//             size: 22,
//           ),
//           const SizedBox(width: 3),
//           Text(
//             campaign.venue,
//             style: const TextStyle(fontSize: 12),
//           ),
//           const SizedBox(
//             width: 15,
//           ),
//           const Icon(
//             Icons.lock_clock,
//             size: 20,
//           ),
//           const SizedBox(width: 3),
//           Text(campaign.time.toString()),
//         ],
//       ),
//       onTap: () {
//         Navigator.push(
//             context,
//             MaterialPageRoute(
//                 builder: (context) => Campaign_Solo_UI(
//                       campaignId: campaign.id,
//                     )));
//       },
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:scoring_game/model/All_Campaign/all_campaign_model.dart';
import 'package:scoring_game/model/All_Campaign/all_campaign_provider.dart';
import 'package:scoring_game/providers/auth_provider.dart';
import 'package:scoring_game/utils.dart';
import 'package:scoring_game/view/campaign_solo.dart';

class Campaign_UI extends StatefulWidget {
  const Campaign_UI({super.key});

  @override
  State<Campaign_UI> createState() => _Campaign_UIState();
}

class _Campaign_UIState extends State<Campaign_UI> {
  bool _isDrawerOpen = false;
  bool _isContainerOpen = false;

  @override
  void initState() {
    super.initState();
  }

  Future<void> _refreshData(BuildContext context) async {
    await Provider.of<CampaignProvider>(context, listen: false).fetchCampaign();
  }

  void _toggleDrawer(BuildContext context) {
    setState(() {
      _isDrawerOpen = !_isDrawerOpen;
    });
    if (_isDrawerOpen) {
      Scaffold.of(context).openDrawer();
    } else {
      Scaffold.of(context).openEndDrawer();
    }
  }

  void _toggleDropdown() {
    setState(() {
      _isContainerOpen = !_isContainerOpen;
    });
  }

  @override
  Widget build(BuildContext context) {
    var size = MediaQuery.of(context).size;
    return RefreshIndicator(
      onRefresh: () => _refreshData(context),
      child: Scaffold(
        backgroundColor: AppColor.primaryColor,
        drawer: Drawer(
          child: Container(
            color: TextColor.primaryColor,
            child: ListView(
              padding: EdgeInsets.zero,
              children: [
                const DrawerHeader(
                  decoration: BoxDecoration(
                    color: Colors.transparent,
                  ),
                  child: Text(''),
                ),
                ListTile(
                  title: const Text('Dashboard'),
                  onTap: () {},
                ),
                ListTile(
                  title: const Text('Group'),
                  onTap: () {},
                ),
                ListTile(
                  title: const Text('Profile'),
                  onTap: () {},
                ),
              ],
            ),
          ),
        ),
        body: Consumer<CampaignProvider>(
          builder: (context, campaignProvider, _) {
            if (campaignProvider.campaign.isEmpty) {
              return const Center(
                child: CircularProgressIndicator(),
              );
            } else {
              return SingleChildScrollView(
                physics: const AlwaysScrollableScrollPhysics(),
                child: SafeArea(
                  child: Builder(
                    builder: (BuildContext context) {
                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Padding(
                            padding: const EdgeInsets.fromLTRB(20, 25, 20, 8),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                IconButton(
                                  onPressed: () => _toggleDrawer(context),
                                  icon: const Icon(
                                    Icons.menu,
                                    size: 40,
                                    color: TextColor.primaryColor,
                                  ),
                                ),
                                Center(
                                  child: Image.asset(
                                    "assets/new_logo.png",
                                    width: 100,
                                    height: 100,
                                    fit: BoxFit.contain,
                                  ),
                                ),
                                GestureDetector(
                                  onTap: _toggleDropdown,
                                  child: Column(
                                    children: [
                                      Container(
                                        padding: const EdgeInsets.symmetric(
                                            horizontal: 10, vertical: 5),
                                        decoration: BoxDecoration(
                                          borderRadius:
                                              BorderRadius.circular(8),
                                        ),
                                        child: Row(
                                          children: [
                                            const Icon(Icons.person,
                                                size: 20,
                                                color: TextColor.primaryColor),
                                            const SizedBox(width: 5),
                                            Consumer<AuthProvider>(
                                              builder:
                                                  (context, authProvider, _) {
                                                return Text(
                                                  authProvider
                                                      .userSession!.email,
                                                  style: const TextStyle(
                                                    color:
                                                        TextColor.primaryColor,
                                                    fontSize: 14,
                                                  ),
                                                );
                                              },
                                            ),
                                            Icon(
                                              _isContainerOpen
                                                  ? Icons.arrow_drop_up
                                                  : Icons.arrow_drop_down,
                                              size: 20,
                                              color: TextColor.primaryColor,
                                            ),
                                          ],
                                        ),
                                      ),
                                      const SizedBox(
                                        height: 15,
                                      ),
                                      if (_isContainerOpen)
                                        GestureDetector(
                                          onTap: () {
                                            Provider.of<AuthProvider>(context,
                                                    listen: false)
                                                .logout(context);
                                          },
                                          child: Container(
                                            decoration: BoxDecoration(
                                                color: AppColor.secondaryColor,
                                                borderRadius:
                                                    BorderRadius.circular(5)),
                                            height: 30,
                                            width: 60,
                                            child: const Center(
                                              child: Text(
                                                'Log Out',
                                                style: TextStyle(
                                                  color: TextColor.primaryColor,
                                                ),
                                              ),
                                            ),
                                          ),
                                        ),
                                    ],
                                  ),
                                ),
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
                                const Text(
                                  "All Tournaments",
                                  style: TextStyle(
                                      color: TextColor.primaryColor,
                                      fontSize: 30,
                                      fontWeight: FontWeight.bold),
                                ),
                                const SizedBox(height: 5),
                                const SizedBox(height: 15),
                                ListView.builder(
                                  shrinkWrap: true,
                                  physics: const NeverScrollableScrollPhysics(),
                                  itemCount: campaignProvider.campaign.length,
                                  itemBuilder: (context, index) {
                                    return Container(
                                      margin: const EdgeInsets.symmetric(
                                          vertical: 8),
                                      padding: const EdgeInsets.all(8),
                                      decoration: BoxDecoration(
                                        color: TextColor.primaryColor,
                                        borderRadius: BorderRadius.circular(10),
                                      ),
                                      child: campaignTile(
                                          campaignProvider.campaign[index],
                                          size),
                                    );
                                  },
                                ),
                              ],
                            ),
                          ),
                        ],
                      );
                    },
                  ),
                ),
              );
            }
          },
        ),
      ),
    );
  }

  Widget campaignTile(Campaign campaign, Size size) {
    return ListTile(
      leading: Image.asset("assets/new_logo.png"),
      trailing: const Icon(Icons.arrow_forward_ios),
      title: Text(
        campaign.title,
        style: const TextStyle(fontSize: 19),
      ),
      subtitle: Row(
        children: [
          const Icon(
            Icons.place_outlined,
            size: 22,
          ),
          const SizedBox(width: 3),
          Text(
            campaign.venue,
            style: const TextStyle(fontSize: 12),
          ),
          const SizedBox(
            width: 15,
          ),
          const Icon(
            Icons.lock_clock,
            size: 20,
          ),
          const SizedBox(width: 3),
          Text(campaign.time.toString()),
        ],
      ),
      onTap: () {
        Navigator.push(
            context,
            MaterialPageRoute(
                builder: (context) => Campaign_Solo_UI(
                      campaignId: campaign.id,
                    )));
      },
    );
  }
}
