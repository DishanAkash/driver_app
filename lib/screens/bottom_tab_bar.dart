import 'package:e_driver/screens/history.dart';
import 'package:e_driver/screens/offline/offline.screen.dart';
import 'package:e_driver/screens/pending_jobs.dart';
import 'package:e_driver/screens/settings.dart';
import 'package:e_driver/services/check_internet_connection_provider.dart';
import 'package:e_driver/services/localization_service.dart';
import 'package:e_driver/settings/constants.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'current_jobs.dart';

class  BottomTabBarHomeScreen extends StatefulWidget {
  @override
  State<BottomTabBarHomeScreen> createState() => _BottomTabBarHomeScreenState();
}

class _BottomTabBarHomeScreenState extends State<BottomTabBarHomeScreen>
    with TickerProviderStateMixin {
  late TabController tabController;
  //CheckInternet? _checkInternet;

  @override
  void initState() {
   // _checkInternet = Provider.of<CheckInternet>(context, listen: false);
  //  _checkInternet?.checkRealtimeConnection();
    super.initState();
    tabController = TabController(
      initialIndex: 0,
      length: 5,
      vsync: this,
    );
  }

  viewPendingJobs() {
    tabController.animateTo(2);
  }

  @override
  Widget build(BuildContext context) {
    return
      // Consumer<CheckInternet>(builder: (context, provider, child) {
      // if (provider.status == "Offline") {
      //   //Navigator.pop(context);
      //   return  Image(
      //     image: AssetImage('assets/no_internet.gif'),
      //     height: 2.5,
      //     width: 2.5,
      //   );
      // }
      //   return
          DefaultTabController(
          length: 5,
          child: Scaffold(
            bottomNavigationBar: menu(context),
            body: TabBarView(
              controller: tabController,
              children: [
                CurrentJobs(callback: viewPendingJobs),
                HistoryScreen(),
                PendingJobs(),
                 Offline(),
                Settings(),

              ],
            ),
          ),
        );
      }



  Widget menu(BuildContext context) {
    return Container(
      color: mainAppColor,
      child: TabBar(
        controller: tabController,
        labelColor: Colors.white,
        unselectedLabelColor: Colors.white70,
        indicatorSize: TabBarIndicatorSize.tab,
        indicatorPadding: EdgeInsets.all(5.0),
        indicatorColor: mainAppColor,
        labelStyle: TextStyle(fontSize: 9, fontWeight: FontWeight.bold),
        tabs: [
          Tab(
            text: AppLocalizations.of(context)!.translate('current_job'),
            icon: Image(
              image: AssetImage('assets/target.png'),
              width: 20,
              height: 20,
              color: Colors.white,
            ),
          ),
          Tab(
            text: AppLocalizations.of(context)!.translate('job_history'),
            icon: Icon(Icons.history),
          ),
          Tab(
            text: AppLocalizations.of(context)!.translate('pending_jobs'),
            icon: Icon(Icons.reply),
          ),
          Tab(
            text: AppLocalizations.of(context)!.translate('offline'),
            icon: Icon(Icons.offline_bolt),
          ),
          Tab(
            text: AppLocalizations.of(context)!.translate('settings'),
            icon: Icon(Icons.settings),
          ),
        ],
      ),
    );
  }
}
