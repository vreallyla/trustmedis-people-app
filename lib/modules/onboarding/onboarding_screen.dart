import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:trustmedis_careezy/common/constants/routes_keys.dart';
import 'package:trustmedis_careezy/common/controllers/storage_controller.dart';
import 'package:trustmedis_careezy/common/widgets/layouts/onboarding_scafold.dart';
import 'package:trustmedis_careezy/modules/onboarding/onboarding_model.dart';
import 'package:trustmedis_careezy/modules/onboarding/onboarding_vars.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final storageC = StorageController();
  OnboardingModel onboardingDetails = screenData[0];
  int pageNumber = 0;

  @override
  void initState() {
    String? pageFromGetX = Get.parameters[paramsOnboardingPage];

    // cond: chnage index when has params from getx
    if (pageFromGetX != null) setData(int.parse(pageFromGetX));

    super.initState();
  }

  // cond: next index has data
  bool hasNext() => pageNumber < (screenData.length - 1);

  // setters: update init data
  void setData(int setPageTo) {
    if (screenData.length > setPageTo) {
      pageNumber = setPageTo;
      onboardingDetails = screenData[setPageTo];
      setState(() {});
    }
  }

// event: change data index or go to login
  void buttonAction() {
    if (hasNext()) {
      setData(pageNumber + 1);
    } else {
      storageC.changeFirstLaunched(false);
      Get.toNamed(RouteKeys().auth);
    }
  }

  @override
  Widget build(BuildContext context) {
    return OnboardingScafold(
        title: onboardingDetails.title,
        description: onboardingDetails.description,
        buttonText: hasNext() ? 'Next >' : 'Get Started',
        buttonWidth: 170,
        buttonAction: buttonAction);
  }
}
