import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:trustmedis_careezy/common/utils/error_helpers.dart';
import 'package:trustmedis_careezy/common/widgets/buttons/button_border.dart';
import 'package:trustmedis_careezy/common/widgets/buttons/button_primary.dart';
import 'package:trustmedis_careezy/common/widgets/spacing/m_spacing_gap.dart';
import 'package:trustmedis_careezy/common/widgets/spacing/models/m_spacing_model.dart';

class ButtonBackOrSubmitForm extends StatelessWidget {
  const ButtonBackOrSubmitForm({
    super.key,
    this.onBack,
    this.onSubmit,
    this.isLoading = false,
    this.textSubmit = 'Ajukan',
    this.textBack = 'Batal',
    this.withoutHorizontalPadding = false,
    this.isDanger = false,
  });

  final void Function()? onBack;
  final void Function()? onSubmit;
  final String textSubmit;
  final String textBack;
  final bool isLoading;
  final bool withoutHorizontalPadding;
  final bool isDanger;

  @override
  Widget build(BuildContext context) {
    void runSubmit() {
      if (onSubmit == null) return ErrorHelpers().toComingSoon();
      onSubmit!();
    }

    return Container(
      padding: EdgeInsets.only(
        left: withoutHorizontalPadding ? 0 : spacingList[SpacingLevel.l2]!,
        right: withoutHorizontalPadding ? 0 : spacingList[SpacingLevel.l2]!,
        top: spacingList[SpacingLevel.l2]!,
        bottom: spacingList[SpacingLevel.l3]!,
      ),
      width: MediaQuery.of(context).size.width,
      color: Colors.white,
      child: Row(
        children: [
          Expanded(
            child: ButtonBorder(
              textButton: textBack,
              onPressed: onBack ?? Get.back,
              level: ButtonLevel.md,
              isDisabled: isLoading,
            ),
          ),
          const MSpacingGap(
            level: SpacingLevel.l2,
            symmetric: MSpacingType.horizontal,
          ),
          Expanded(
            child: ButtonPrimary(
              textButton: textSubmit,
              isDanger: isDanger,
              onPressed: runSubmit,
              level: ButtonLevel.md,
              isLoading: isLoading,
            ),
          ),
        ],
      ),
    );
  }
}
