import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:trustmedis_careezy/common/constants/assets.dart';

class HeaderLogo extends StatelessWidget {
  const HeaderLogo({
    super.key,
    required this.headerImage,
  });

  final String headerImage;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: Get.height * .35,
      child: Stack(
        children: [
          Positioned.fill(
            child: Image.asset(headerImage, fit: BoxFit.cover),
          ),
          Center(
            child: SvgPicture.asset(Assets.careezyWhite),
          ),
        ],
      ),
    );
  }
}
