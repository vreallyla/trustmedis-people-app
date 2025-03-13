import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:trustmedis_careezy/common/constants/assets.dart';
import 'package:trustmedis_careezy/common/controllers/validate_controller.dart';
import 'package:trustmedis_careezy/common/utils/error_helpers.dart';
import 'package:trustmedis_careezy/common/utils/log.dart';
import 'package:trustmedis_careezy/common/widgets/buttons/button_icon.dart';
import 'package:trustmedis_careezy/common/widgets/forms/input_text.dart';
import 'package:trustmedis_careezy/common/widgets/spacing/m_spacing_side.dart';
import 'package:trustmedis_careezy/common/widgets/spacing/models/m_spacing_model.dart';
import 'package:trustmedis_careezy/modules/notification/notification_controller.dart';
import 'package:trustmedis_careezy/modules/notification/widgets/notification_filter_bottom_sheet.dart';
import 'package:trustmedis_careezy/styles/m_colors.dart';

class NotificationFilterBasic extends StatefulWidget {
  const NotificationFilterBasic({super.key});

  @override
  State<NotificationFilterBasic> createState() =>
      _NotificationFilterBasicState();
}

class _NotificationFilterBasicState extends State<NotificationFilterBasic> {
  final controller = Get.find<NotificationController>();

  final text = TextEditingController();

  final validate = Get.find<ValidateController>();

  void showButtonSheet() {
    Get.bottomSheet(const NotificationFilterBottomSheet());
  }

  @override
  Widget build(BuildContext context) {
    return MSpacingSide(
      bottomLevel: SpacingLevel.l2,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.only(top: 2),
                  child: MSpacingSide(
                    rightLevel: SpacingLevel.l1,
                    child: Stack(
                      children: [
                        InputText(
                          hideLabel: true,
                          withoutEnterSpace: true,
                          formHelpers: controller.formHelpers,
                          name: NotificationController.vSearch,
                          prefixIcon: IconButton(
                            onPressed: null,
                            padding: EdgeInsets.zero,
                            icon: SvgPicture.asset(
                              Assets.iconSearch,
                              width: 26,
                            ),
                          ),
                          controller: controller.formHelpers.getTextController(
                              NotificationController.vSearch),
                          label: 'Search',
                          placeholder: 'Cari Data',
                          textInputAction: TextInputAction.search,
                          onSubmitted: (val) => {
                            Logger().error({'message', val})
                          },
                        ),
                        InkWell(
                          onTap: ErrorHelpers().toComingSoon,
                          child: const SizedBox(
                            height: 50,
                            width: double.infinity,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              ButtonIcon(
                width: 47,
                height: 47,
                onPressed: showButtonSheet,
                imgUrl: Assets.iconFilter,
                borderColor: MColors.grey.l4,
              )
            ],
          ),
        ],
      ),
    );
  }
}
