import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:scoring_game/core/di/service_locator.dart';
import 'package:scoring_game/features/campaign_detail/domain/entities/group.dart';
import 'package:scoring_game/features/campaign_detail/presentation/campaign_detail_cubit.dart';
import 'package:scoring_game/utils.dart';

class CampaignDetailPage extends StatefulWidget {
  final String campaignId;

  const CampaignDetailPage({super.key, required this.campaignId});

  @override
  State<CampaignDetailPage> createState() => _CampaignDetailPageState();
}

class _CampaignDetailPageState extends State<CampaignDetailPage> {
  @override
  Widget build(BuildContext context) {
    var size = MediaQuery.of(context).size;
    return BlocProvider(
      create: (_) => sl<CampaignDetailCubit>()..load(widget.campaignId),
      child: Scaffold(
        backgroundColor: AppColor.primaryColor,
        body: BlocBuilder<CampaignDetailCubit, CampaignDetailState>(
          builder: (context, state) {
            return state.when(
              initial: () => const Center(child: CircularProgressIndicator()),
              loading: () => const Center(child: CircularProgressIndicator()),
              error: (message) => Center(child: Text("Error: $message")),
              loaded: (campaign, groups) => RefreshIndicator(
                onRefresh: () =>
                    context.read<CampaignDetailCubit>().load(widget.campaignId),
                child: SingleChildScrollView(
                  physics: const AlwaysScrollableScrollPhysics(),
                  child: SafeArea(
                    child: Column(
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
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      const Text(
                                        "Tournaments Details",
                                        style: TextStyle(
                                          decoration: TextDecoration.underline,
                                          decorationThickness: 2,
                                          decorationColor:
                                              AppColor.secondaryColor,
                                          color: TextColor.primaryColor,
                                          fontSize: 18,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                      const SizedBox(height: 8),
                                      Text(
                                        campaign.title,
                                        style: const TextStyle(
                                          color: TextColor.primaryColor,
                                          fontSize: 17,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                      const SizedBox(height: 8),
                                      Row(
                                        children: [
                                          const Icon(
                                            Icons.place_outlined,
                                            size: 24,
                                            color: AppColor.accentTeal,
                                          ),
                                          const SizedBox(width: 3),
                                          Text(
                                            "Venue: ${campaign.venue}",
                                            style: const TextStyle(
                                              color: TextColor.primaryColor,
                                              fontSize: 15,
                                              fontWeight: FontWeight.w600,
                                            ),
                                          ),
                                          const SizedBox(width: 15),
                                          const Icon(
                                            Icons.lock_clock,
                                            size: 20,
                                            color: AppColor.accentTeal,
                                          ),
                                          const SizedBox(width: 3),
                                          Text(
                                            "Time: ${campaign.time}",
                                            style: const TextStyle(
                                              color: TextColor.primaryColor,
                                              fontSize: 15,
                                              fontWeight: FontWeight.w600,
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
                                  letterSpacing: 0.3,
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
                                      gradient: const LinearGradient(
                                        colors: [
                                          AppColor.surface,
                                          AppColor.primaryColor,
                                        ],
                                        begin: Alignment.topLeft,
                                        end: Alignment.bottomRight,
                                      ),
                                      borderRadius: BorderRadius.circular(12),
                                      boxShadow: [
                                        BoxShadow(
                                          color: Colors.black
                                              .withValues(alpha: 0.25),
                                          blurRadius: 10,
                                          offset: const Offset(0, 5),
                                        ),
                                      ],
                                    ),
                                    child: _soloRow(
                                      groups[index],
                                      size,
                                      widget.campaignId,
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

  Widget _soloRow(Group soloCampaign, Size size, String campaignId) {
    return ListTile(
      trailing: const Icon(Icons.arrow_forward_ios),
      title: Row(
        children: [
          Text(
            "${soloCampaign.name}  -  ",
            style: const TextStyle(
              fontSize: 18,
              color: TextColor.primaryColor,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(width: 5),
          Text(
            soloCampaign.type,
            style: const TextStyle(
              fontSize: 18,
              color: AppColor.accentTeal,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
      subtitle: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            soloCampaign.noOfPlayer.toString(),
            style: const TextStyle(
              fontSize: 16,
              color: AppColor.secondaryColor,
              fontWeight: FontWeight.w600,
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
                soloCampaign.gameStatus.toLowerCase(),
                style: const TextStyle(
                  color: TextColor.primaryColor,
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),
        ],
      ),
      onTap: () {
        context.push('/campaign/$campaignId/group/${soloCampaign.id}');
      },
    );
  }
}
