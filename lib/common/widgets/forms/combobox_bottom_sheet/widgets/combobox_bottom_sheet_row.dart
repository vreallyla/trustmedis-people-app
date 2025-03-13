import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:trustmedis_careezy/common/constants/assets.dart';
import 'package:trustmedis_careezy/common/widgets/forms/combobox/models/combobox_model.dart';
import 'package:trustmedis_careezy/common/widgets/forms/combobox_bottom_sheet/input_combobox_bottom_sheet_controller.dart';
import 'package:trustmedis_careezy/common/widgets/spacing/m_spacing.dart';
import 'package:trustmedis_careezy/common/widgets/spacing/m_spacing_gap.dart';
import 'package:trustmedis_careezy/common/widgets/spacing/m_spacing_side.dart';
import 'package:trustmedis_careezy/common/widgets/spacing/models/m_spacing_model.dart';
import 'package:trustmedis_careezy/common/widgets/typography/m_text.dart';
import 'package:trustmedis_careezy/common/widgets/typography/models/m_text_model.dart';
import 'package:trustmedis_careezy/common/widgets/typography/models/typography_model.dart';
import 'package:trustmedis_careezy/styles/m_colors.dart';

class ComboBoxBottomSheetRow extends StatelessWidget {
  const ComboBoxBottomSheetRow(
      {super.key, required this.data, this.isMulti = false});
  final ComboBoxModel data;
  final bool isMulti;

  @override
  Widget build(BuildContext context) {
    final c = Get.find<InputComboBoxBottomSheetController>();

    void onChanges() {
      final tempVal = c.formHelpers
          .getComboBoxValues(InputComboBoxBottomSheetController.kTempVal);

      if (!tempVal.any((element) => element.value == data.value)) {
        tempVal.add(data);

        if (!isMulti) {
          tempVal.removeWhere((element) => element.value != data.value);
        }
      } else {
        if (!isMulti) return;
        tempVal.removeWhere((element) => element.value == data.value);
      }
    }

    Obx checkBoxSwitch() {
      return Obx(
        () {
          final isChecked = c.formHelpers
              .getComboBoxValues(InputComboBoxBottomSheetController.kTempVal)
              .any((element) => element.value == data.value);

          return Container(
            height: 20,
            width: 20,
            decoration: BoxDecoration(
              color: isChecked ? MColors.blueIHC.l6 : Colors.white,
              border: Border.all(
                  color: typographyLightColor, width: !isChecked ? 1 : 0),
              borderRadius: const BorderRadius.all(
                Radius.circular(4),
              ),
            ),
            child: MSpacing(
              level: SpacingLevel.l0,
              child: SvgPicture.asset(
                Assets.iconCheckWhiteMini,
              ),
            ),
          );
        },
      );
    }

    return MSpacingSide(
      bottomLevel: SpacingLevel.l2,
      child: InkWell(
        onTap: onChanges,
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            checkBoxSwitch(),
            const MSpacingGap(
              symmetric: MSpacingType.horizontal,
              level: SpacingLevel.l2,
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.only(top: 2.5),
                child: MText(
                  text: data.label,
                  level: MTextLevel.sm,
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}
