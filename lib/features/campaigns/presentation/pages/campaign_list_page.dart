import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:scoring_game/features/auth/presentation/auth_cubit.dart';
import 'package:scoring_game/features/campaigns/presentation/campaign_cubit.dart';
import 'package:scoring_game/features/campaigns/domain/entities/campaign.dart';
import 'package:scoring_game/utils.dart';

class CampaignListPage extends StatefulWidget {
  const CampaignListPage({super.key});

  @override
  State<CampaignListPage> createState() => _CampaignListPageState();
}

class _CampaignListPageState extends State<CampaignListPage> {
  bool _isDrawerOpen = false;
  bool _isContainerOpen = false;

  Future<void> _refreshData(BuildContext context) async {
    await context.read<CampaignCubit>().loadCampaigns();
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
    return RefreshIndicator(
      onRefresh: () async {
        await context.read<CampaignCubit>().loadCampaigns();
      },
      child: Scaffold(
        backgroundColor: AppColor.primaryColor,
        drawer: Drawer(
          child: Container(
            color: AppColor.surface,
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
        body: BlocBuilder<CampaignCubit, CampaignState>(
          builder: (context, state) {
            return state.when(
              initial: () => const Center(child: CircularProgressIndicator()),
              loading: () => const Center(child: CircularProgressIndicator()),
              error: (message) => _errorState(context, message),
              loaded: (campaigns) => SingleChildScrollView(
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
                                            BlocBuilder<AuthCubit, AuthState>(
                                              builder: (context, state) {
                                                return Text(
                                                  state.maybeWhen(
                                                      authenticated: (user) =>
                                                          user.email,
                                                      orElse: () => ""),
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
                                            context.read<AuthCubit>().logout();
                                            context.go('/');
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
                                      fontWeight: FontWeight.bold,
                                      letterSpacing: 0.5),
                                ),
                                const SizedBox(height: 5),
                                const SizedBox(height: 15),
                                if (campaigns.isEmpty)
                                  const Text(
                                    "No tournaments available right now.",
                                    style: TextStyle(
                                      color: TextColor.primaryColor,
                                    ),
                                  )
                                else
                                  ListView.builder(
                                    shrinkWrap: true,
                                    physics:
                                        const NeverScrollableScrollPhysics(),
                                    itemCount: campaigns.length,
                                    itemBuilder: (context, index) {
                                      return Container(
                                        margin: const EdgeInsets.symmetric(
                                            vertical: 8),
                                        padding: const EdgeInsets.all(8),
                                        decoration: BoxDecoration(
                                          gradient: const LinearGradient(
                                            colors: [
                                              AppColor.surface,
                                              AppColor.primaryColor,
                                            ],
                                            begin: Alignment.topLeft,
                                            end: Alignment.bottomRight,
                                          ),
                                          borderRadius:
                                              BorderRadius.circular(14),
                                          boxShadow: [
                                            BoxShadow(
                                              color: Colors.black
                                                  .withValues(alpha: 0.25),
                                              blurRadius: 12,
                                              offset: const Offset(0, 6),
                                            ),
                                          ],
                                        ),
                                        child: campaignTile(
                                          campaigns[index],
                                        ),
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
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _errorState(BuildContext context, String message) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              message,
              textAlign: TextAlign.center,
              style: const TextStyle(color: TextColor.primaryColor),
            ),
            const SizedBox(height: 12),
            ElevatedButton(
              onPressed: () => _refreshData(context),
              child: const Text("Retry"),
            ),
          ],
        ),
      ),
    );
  }

  Widget campaignTile(Campaign campaign) {
    return ListTile(
      leading: Image.asset("assets/new_logo.png"),
      trailing:
          const Icon(Icons.arrow_forward_ios, color: AppColor.secondaryColor),
      title: Text(
        campaign.title,
        style: const TextStyle(
          fontSize: 19,
          fontWeight: FontWeight.w700,
          color: TextColor.primaryColor,
        ),
      ),
      subtitle: Row(
        children: [
          const Icon(
            Icons.place_outlined,
            size: 22,
            color: AppColor.accentTeal,
          ),
          const SizedBox(width: 3),
          Text(
            campaign.venue,
            style: const TextStyle(
              fontSize: 12,
              color: TextColor.primaryColor,
            ),
          ),
          const SizedBox(
            width: 15,
          ),
          const Icon(
            Icons.lock_clock,
            size: 20,
            color: AppColor.accentTeal,
          ),
          const SizedBox(width: 3),
          Text(
            campaign.time.toString(),
            style: const TextStyle(
              color: TextColor.primaryColor,
            ),
          ),
        ],
      ),
      onTap: () {
        context.push('/campaign/${campaign.id}');
      },
    );
  }
}
