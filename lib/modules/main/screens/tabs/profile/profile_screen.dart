import 'dart:io';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:trustmedis_careezy/modules/main/screens/tabs/profile/profile_controller.dart';
import 'package:trustmedis_careezy/modules/main/screens/tabs/profile/widgets/profile_list.dart';
import 'package:trustmedis_careezy/modules/main/screens/tabs/profile/widgets/profile_sliver_header.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // controller init
    final controller = Get.put(ProfileController());

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        bottom: Platform.isAndroid,
        child: RefreshIndicator(
          onRefresh: () async {
            await controller.getProfiles();
          },
          child: CustomScrollView(
            slivers: <Widget>[
              const ProfileSliderHeader(),
              SliverList(
                delegate: SliverChildListDelegate([const ProfileList()]),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
