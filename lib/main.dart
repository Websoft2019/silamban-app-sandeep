import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:scoring_game/model/All_Campaign/all_campaign_provider.dart';
import 'package:scoring_game/providers/auth_provider.dart';
import 'package:scoring_game/view/login_screen.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  SharedPreferences prefs = await SharedPreferences.getInstance();
  runApp(MyApp(prefs: prefs));
}

class MyApp extends StatelessWidget {
  final SharedPreferences prefs;

  const MyApp({required this.prefs, super.key});

  @override
  Widget build(BuildContext context) {
    // String? campaignId = prefs.getString('campaignId');
    return MultiProvider(
      providers: [
        ChangeNotifierProvider<AuthProvider>(
            create: (context) => AuthProvider()),
        ChangeNotifierProvider<CampaignProvider>(
            create: (context) => CampaignProvider()),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Silambaam',
        // home: Campaign_Solo_UI(campaignId: campaignId ?? ''),
        home: LoginPage(),
      ),
    );
  }
}
