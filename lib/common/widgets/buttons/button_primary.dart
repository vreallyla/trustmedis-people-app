import 'package:flutter/material.dart';
import 'package:iconify_design/iconify_design.dart';
import 'package:trustmedis_careezy/common/constants/message.dart';
import 'package:trustmedis_careezy/common/models/toast_message_model.dart';
import 'package:trustmedis_careezy/common/utils/dialog_helpers.dart';
import 'package:trustmedis_careezy/common/utils/toast_helpers.dart';
import 'package:trustmedis_careezy/common/widgets/buttons/button_vars.dart';
import 'package:trustmedis_careezy/common/widgets/spacing/m_spacing.dart';
import 'package:trustmedis_careezy/common/widgets/spacing/models/m_spacing_model.dart';
import 'package:trustmedis_careezy/common/widgets/typography/m_text.dart';
import 'package:trustmedis_careezy/common/widgets/typography/models/m_text_model.dart';
import 'package:trustmedis_careezy/styles/m_colors.dart';

enum ButtonLevel { sm, md, lg }

class ButtonPrimary extends StatelessWidget {
  const ButtonPrimary({
    super.key,
    required this.textButton,
    this.textLoading = 'Sedang Dikirim...',
    this.width,
    this.loadMsg,
    this.disabledMsg,
    this.isLoading = false,
    this.isDisabled = false,
    this.isDanger = false,
    this.level = ButtonLevel.lg,
    this.isSoft = false,
    this.hiddenWhenKeyboardOpen = false,
    this.child,
    this.withIcon = false,
    required this.onPressed,
  });

  final String textButton;
  final String textLoading;
  final bool isLoading;
  final bool isDisabled;
  final String? loadMsg;
  final String? disabledMsg;
  final bool hiddenWhenKeyboardOpen;
  final bool isDanger;
  final ButtonLevel level;
  final bool isSoft;
  final double? width;
  final Widget? child;
  final bool withIcon;
  final void Function()? onPressed;

  @override
  Widget build(BuildContext context) {
    final Color bgBold = isDanger ? MColors.red.l6 : MColors.secondary.l6;
    final Color bgSoft = MColors.secondary.l1;
    final double height = ButtonVars.getHeight(level);
    final MTextLevel fontSize = ButtonVars.getfontSize(level);

    void beforePressed() {
      if (!isDisabled && !isLoading && onPressed != null) {
        FocusScope.of(context).unfocus();
        onPressed!();
      } else if (isLoading) {
        ToastHelpers().run(
          ToastMessageModel(
            message: loadMsg ??
                Message.btnLoading(
                  textButton.toLowerCase(),
                ),
            typeMsg: ToastMessageType.information,
          ),
        );
      } else if (isDisabled) {
        ToastHelpers().run(
          ToastMessageModel(
            message: disabledMsg ??
                Message.btnDisabled(
                  textButton.toLowerCase(),
                ),
            typeMsg: ToastMessageType.information,
          ),
        );
      } else {
        DialogHelpers().commingSoon();
      }
    }

    // ignore: non_constant_identifier_names
    Widget Button() =>
        MediaQuery.of(context).viewInsets.bottom > 0 && hiddenWhenKeyboardOpen
            ? const SizedBox()
            : withIcon
                ? Directionality(
                    textDirection: TextDirection.rtl,
                    child: ElevatedButton.icon(
                      icon: IconifyIcon(
                        icon: 'tabler:arrow-right',
                        size: spacingList[SpacingLevel.l2]!,
                        color: Colors.white,
                      ),
                      style: ButtonStyle(
                        padding: WidgetStateProperty.all(
                          const EdgeInsets.symmetric(horizontal: 0),
                        ),
                        shape: WidgetStateProperty.all<RoundedRectangleBorder>(
                            RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(4.0),
                        )),
                        backgroundColor: WidgetStateColor.resolveWith(
                          (states) => (isDisabled
                                  ? MColors.grey.l2
                                  : isSoft
                                      ? bgSoft
                                      : bgBold)
                              .withAlpha(
                            ((isLoading ? 0.4 : 1) * 255).toInt(),
                          ),
                        ),
                      ),
                      onPressed: beforePressed,
                      label: child ??
                          MText(
                            text: isLoading ? (textLoading) : textButton,
                            level: fontSize,
                            color: (isDisabled
                                ? MColors.grey.l5
                                : isSoft
                                    ? bgBold
                                    : Colors.white),
                          ),
                    ),
                  )
                : ElevatedButton(
                    style: ButtonStyle(
                      padding: WidgetStateProperty.all(
                        const EdgeInsets.symmetric(horizontal: 0),
                      ),
                      shape: WidgetStateProperty.all<RoundedRectangleBorder>(
                          RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(4.0),
                      )),
                      backgroundColor: WidgetStateColor.resolveWith(
                        (states) => (isDisabled
                                ? MColors.grey.l2
                                : isSoft
                                    ? bgSoft
                                    : bgBold)
                            .withAlpha(
                          ((isLoading ? 0.4 : 1) * 255).toInt(),
                        ),
                      ),
                    ),
                    onPressed: beforePressed,
                    child: MSpacing(
                      level: SpacingLevel.l2,
                      symmetric: MSpacingType.horizontal,
                      child: child ??
                          MText(
                            text: isLoading ? (textLoading) : textButton,
                            level: fontSize,
                            color: (isDisabled
                                ? MColors.grey.l5
                                : isSoft
                                    ? bgBold
                                    : Colors.white),
                          ),
                    ),
                  );

    return width == null
        ? SizedBox(
            height: height,
            child: Button(),
          )
        : SizedBox(
            height: height,
            width: width,
            child: Button(),
          );
  }
}
