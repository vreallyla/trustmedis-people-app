import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:trustmedis_careezy/modules/main/screens/tabs/home_old/home_old_controller.dart';
import 'package:trustmedis_careezy/modules/main/screens/tabs/home_old/widget/home_old_menu_box.dart';
import 'package:trustmedis_careezy/modules/main/screens/tabs/home_old/widget/home_old_sliver_header.dart';
import 'package:trustmedis_careezy/modules/main/screens/tabs/home_old/widget/home_old_summary.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

// [SliverAppBar]s are typically used in [CustomScrollView.slivers], which in
  @override
  Widget build(BuildContext context) {
    final _ = [Get.put(HomeController())];

    return Scaffold(
      body: CustomScrollView(
        slivers: <Widget>[
          const HomeSliverHeader(),
          const SliverToBoxAdapter(child: HomeMenuBox()),
          SliverList(
            delegate: SliverChildListDelegate([const HomeSummary()]),
          ),
        ],
      ),
    );
  }
}
