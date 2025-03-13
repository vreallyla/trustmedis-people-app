import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:trustmedis_careezy/common/widgets/spacing/m_spacing_gap.dart';
import 'package:trustmedis_careezy/common/widgets/spacing/models/m_spacing_model.dart';
import 'package:trustmedis_careezy/modules/main/screens/tabs/home_old_2/home_controller.dart';
import 'package:trustmedis_careezy/modules/main/screens/tabs/home_old_2/widget/home_menu_box.dart';
import 'package:trustmedis_careezy/modules/main/screens/tabs/home_old_2/widget/home_sliver_header.dart';
import 'package:trustmedis_careezy/modules/main/screens/tabs/home_old_2/widget/home_summary.dart';
import 'package:trustmedis_careezy/styles/m_colors.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

// [SliverAppBar]s are typically used in [CustomScrollView.slivers], which in
  @override
  Widget build(BuildContext context) {
    final _ = [Get.put(HomeController())];

    return Scaffold(
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(0.0),
        child: AppBar(
          systemOverlayStyle: SystemUiOverlayStyle(
            // Status bar color
            statusBarColor: MColors.blueIHC.l1,
            statusBarIconBrightness: Brightness.dark,
          ),
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            const HomeSliverHeader(),
            Container(
              padding: EdgeInsets.symmetric(
                horizontal: spacingList[SpacingLevel.l2]!,
              ),
              color: MColors.grey.l1,
              child: const Column(
                children: [
                  HomeMenuBox(),
                  MSpacingGap(
                    level: SpacingLevel.l2,
                  ),
                  HomeSummary(),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
