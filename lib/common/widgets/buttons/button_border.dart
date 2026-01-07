import 'package:flutter/material.dart';
import 'package:trustmedis_careezy/common/constants/message.dart';
import 'package:trustmedis_careezy/common/models/toast_message_model.dart';
import 'package:trustmedis_careezy/common/utils/error_helpers.dart';
import 'package:trustmedis_careezy/common/utils/toast_helpers.dart';
import 'package:trustmedis_careezy/common/widgets/buttons/button_primary.dart';
import 'package:trustmedis_careezy/common/widgets/buttons/button_vars.dart';
import 'package:trustmedis_careezy/common/widgets/spacing/m_spacing_gap.dart';
import 'package:trustmedis_careezy/common/widgets/spacing/m_spacing_side.dart';
import 'package:trustmedis_careezy/common/widgets/spacing/models/m_spacing_model.dart';
import 'package:trustmedis_careezy/common/widgets/typography/m_text.dart';
import 'package:trustmedis_careezy/common/widgets/typography/models/m_text_model.dart';
import 'package:trustmedis_careezy/styles/m_colors.dart';

class ButtonBorder extends StatelessWidget {
  const ButtonBorder({
    super.key,
    required this.textButton,
    this.width,
    this.isLoading = false,
    this.loadMsg,
    this.disabledMsg,
    this.isDisabled = false,
    this.isDanger = false,
    this.hiddenWhenKeyboardOpen = false,
    this.level = ButtonLevel.lg,
    this.suffixIcon,
    this.prefixIcon,
    this.onPressed,
  });

  final String textButton;
  final bool isLoading;
  final String? loadMsg;
  final String? disabledMsg;
  final bool isDisabled;
  final bool isDanger;
  final bool hiddenWhenKeyboardOpen;
  final ButtonLevel level;
  final double? width;
  final Widget? suffixIcon;
  final Widget? prefixIcon;
  final void Function()? onPressed;

  @override
  Widget build(BuildContext context) {
    final double height = ButtonVars.getHeight(level);
    final MTextLevel fontSize = ButtonVars.getfontSize(level);

    void excPressed() {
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
        ErrorHelpers().toComingSoon();
      }
    }

    // ignore: non_constant_identifier_names
    Widget Button() =>
        MediaQuery.of(context).viewInsets.bottom > 0 && hiddenWhenKeyboardOpen
            ? const SizedBox()
            : isDisabled
                ? ElevatedButton(
                    onPressed: excPressed,
                    style: ButtonStyle(
                      shape: WidgetStateProperty.all<RoundedRectangleBorder>(
                        RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(4.0),
                        ),
                      ),
                      backgroundColor: WidgetStateProperty.resolveWith(
                        (states) => (MColors.grey.l2),
                      ),
                    ),
                    child: MText(
                      text: isLoading ? 'Sedang Kirim...' : textButton,
                      level: fontSize,
                      color: MColors.grey.l5,
                    ),
                  )
                : OutlinedButton(
                    style: OutlinedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(
                        vertical: 0,
                        horizontal: 16,
                      ),
                      side: BorderSide(
                        width: 1.5,
                        color: isDanger ? MColors.red.l6 : MColors.grey.l4,
                      ),
                      shape: const RoundedRectangleBorder(
                        borderRadius: BorderRadius.all(
                          Radius.circular(4),
                        ),
                      ),
                    ),
                    onPressed: excPressed,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        // HAS SUFFIX ICON
                        if (prefixIcon != null)
                          Row(
                            children: [
                              // GAP
                              MSpacingSide(
                                rightLevel: SpacingLevel.l1,
                                child: prefixIcon!,
                              ),
                              // SUFFIX ICON
                            ],
                          ),
                        MText(
                          text: isLoading ? 'Sedang Kirim...' : textButton,
                          level: fontSize,
                          color: isDanger ? MColors.red.l6 : MColors.dark.l8,
                        ),

                        // HAS SUFFIX ICON
                        if (suffixIcon != null)
                          Row(
                            children: [
                              // GAP
                              const MSpacingGap(
                                symmetric: MSpacingType.horizontal,
                              ),
                              // SUFFIX ICON
                              suffixIcon!,
                            ],
                          )
                      ],
                    ),
                  );

    return Opacity(
        opacity: isLoading ? 0.6 : 1,
        child: width == null
            ? SizedBox(
                height: height,
                child: Button(),
              )
            : SizedBox(
                height: height,
                width: width,
                child: Button(),
              ));
  }
}
