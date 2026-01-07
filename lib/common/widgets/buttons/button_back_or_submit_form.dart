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
    this.isSubmitDisabled = false,
    this.isBackLoading = false,
    this.isBackDisabled = false,
  });

  final void Function()? onBack;
  final void Function()? onSubmit;
  final String textSubmit;
  final String textBack;
  final bool isLoading;
  final bool withoutHorizontalPadding;
  final bool isDanger;
  final bool isBackLoading;
  final bool isSubmitDisabled;
  final bool isBackDisabled;

  @override
  Widget build(BuildContext context) {
    void runSubmit() {
      if (isSubmitDisabled || isLoading || onSubmit == null) {
        return ErrorHelpers().toComingSoon();
      }
      FocusScope.of(context).unfocus();
      onSubmit!();
    }

    void runBack() {
      if (isBackDisabled || isLoading || isBackLoading) return;
      if (onBack == null) return Get.back();
      FocusScope.of(context).unfocus();

      onBack!();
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
              onPressed: runBack,
              level: ButtonLevel.md,
              isDisabled: isBackDisabled || isLoading,
              isLoading: isBackLoading,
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
              isDisabled: isBackLoading || isSubmitDisabled,
            ),
          ),
        ],
      ),
    );
  }
}
