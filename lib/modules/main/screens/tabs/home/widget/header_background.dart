import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:iconify_design/iconify_design.dart';
import 'package:trustmedis_careezy/common/constants/assets.dart';
import 'package:trustmedis_careezy/common/constants/routes_keys.dart';
import 'package:trustmedis_careezy/common/widgets/spacing/models/m_spacing_model.dart';
import 'package:trustmedis_careezy/styles/m_colors.dart';

class HeaderBackground extends StatelessWidget {
  const HeaderBackground({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: Get.height * .3,
      child: Stack(
        children: [
          Positioned.fill(
            child: Image.asset(Assets.headerImage, fit: BoxFit.cover),
          ),
          Padding(
            padding:  EdgeInsets.only(
              left: 16.0,
              right: 16.0,
              top: 32,
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                SvgPicture.asset(Assets.cirqlWhite),
                InkWell(
                  onTap: () => Get.toNamed(
                    RouteKeys().notifications,
                  ),
                  child: Container(
                    padding: EdgeInsets.all(spacingList[SpacingLevel.l1]!),
                    decoration: BoxDecoration(
                      color: MColors.primary.l5,
                      borderRadius: BorderRadius.circular(100),
                    ),
                    child: const IconifyIcon(
                      icon: "tabler:bell-ringing",
                      size: 24,
                      color: Colors.white,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
