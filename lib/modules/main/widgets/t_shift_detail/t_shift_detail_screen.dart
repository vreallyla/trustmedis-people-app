import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:trustmedis_careezy/common/models/width_model.dart';

import 'package:trustmedis_careezy/common/widgets/buttons/button_back_or_exc.dart';

import 'package:trustmedis_careezy/common/widgets/layouts/scafold_main.dart';
import 'package:trustmedis_careezy/common/widgets/spacing/m_spacing.dart';
import 'package:trustmedis_careezy/common/widgets/spacing/m_spacing_side.dart';
import 'package:trustmedis_careezy/common/widgets/spacing/models/m_spacing_model.dart';
import 'package:trustmedis_careezy/common/widgets/typography/m_text.dart';
import 'package:trustmedis_careezy/common/widgets/typography/m_text_input_preview.dart';
import 'package:trustmedis_careezy/modules/main/widgets/t_approval_common/t_approval_common_screen.dart';

import 'package:trustmedis_careezy/modules/main/widgets/t_shift_detail/t_shift_detail_controller.dart';
import 'package:trustmedis_careezy/modules/main/widgets/t_title_common/t_title_common_screen.dart';
import 'package:trustmedis_careezy/styles/m_colors.dart';
import 'package:skeletonizer/skeletonizer.dart';

class TShiftDetailScreen extends StatefulWidget {
  const TShiftDetailScreen({
    super.key,
    required this.title,
    required this.shiftId,
    this.approvalId,
  });

  final String title;
  final int shiftId;
  final int? approvalId;

  @override
  State<TShiftDetailScreen> createState() => _TShiftDetailScreenState();
}

class _TShiftDetailScreenState extends State<TShiftDetailScreen> {
  final controller = Get.put(TShiftDetailController());

  @override
  void initState() {
    controller.vars.value.approvalId = widget.approvalId;
    controller.vars.value.shitfId = widget.shiftId;

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return ScafoldMain(
      title: widget.title,
      backEvent: () => Get.back(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // START: TITLE
          const TTitleCommon(text: 'Approval Process'),
          // END: TITLE

          // START: APPROVAL
          Obx(() => TApprovalCommon(
                approvals: controller.approvalsTemp,
                loading: controller.isLoading(),
              )),
          // END: APPROVAL

          Expanded(
            child: MSpacing(
              level: SpacingLevel.l2,
              child: SizedBox(
                width: double.infinity,
                child: RefreshIndicator(
                  onRefresh: controller.getData,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const MSpacingSide(
                          topLevel: SpacingLevel.l2,
                          bottomLevel: SpacingLevel.l1,
                          child: MText(
                            text: 'Details',
                            isBold: true,
                          )),
                      Expanded(
                        child: Container(
                          decoration: BoxDecoration(
                            border: Border.all(
                              width: 1,
                              color: MColors.grey.l2,
                            ),
                            borderRadius: BorderRadius.circular(
                              WidthModel().get(WidthLevel.l1),
                            ),
                          ),
                          child: MSpacingSide(
                            leftLevel: SpacingLevel.l2,
                            rightLevel: SpacingLevel.l2,
                            topLevel: SpacingLevel.l3,
                            bottomLevel: SpacingLevel.l3,
                            child: Obx(
                              () => ListView.builder(
                                  padding: EdgeInsets.zero,
                                  shrinkWrap: true,
                                  itemCount: controller.vars.value.data.length,
                                  itemBuilder:
                                      (BuildContext context, int index) {
                                    return Obx(
                                      () => Skeletonizer(
                                        enabled: controller.isLoading(),
                                        child: MTextInputPreview(
                                          withHr: true,
                                          label: controller
                                              .vars.value.data[index].label,
                                          value: controller.vars.value
                                                  .data[index].value ??
                                              'loading holder space line',
                                          color: controller
                                              .vars.value.data[index].color,
                                        ),
                                      ),
                                    );
                                  }),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),

          // START: BUTTON FOOTER
          Obx(
            () => controller.showBtnFoot.value
                ? MSpacing(
                    level: SpacingLevel.l2,
                    child: ButtonBackOrExc(
                      disabledBack: controller.isLoading() ||
                          controller.isBtnDisabled.value,
                      disabledExc: controller.isLoading() ||
                          controller.isBtnDisabled.value,
                      onExc: controller.onApprove,
                      onBack: controller.onReject,
                    ),
                  )
                : const SizedBox(),
          ),
          // END: BUTTON FOOTER
        ],
      ),
    );
  }
}
