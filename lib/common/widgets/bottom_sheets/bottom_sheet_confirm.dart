import 'package:flutter/widgets.dart';
import 'package:trustmedis_careezy/common/widgets/buttons/button_back_or_submit_form.dart';
import 'package:trustmedis_careezy/common/widgets/layouts/bottom_sheet_canvas.dart';
import 'package:trustmedis_careezy/common/widgets/spacing/m_spacing.dart';
import 'package:trustmedis_careezy/common/widgets/spacing/models/m_spacing_model.dart';
import 'package:trustmedis_careezy/common/widgets/typography/m_text.dart';
import 'package:trustmedis_careezy/common/widgets/typography/models/m_text_model.dart';
import 'package:trustmedis_careezy/styles/m_colors.dart';

class BottomSheetConfirm extends StatelessWidget {
  const BottomSheetConfirm({
    super.key,
    this.title = 'Konfirmasi',
    this.message = 'Apakah anda yakin ingin melanjutkan?',
    this.btnSubmitText = 'Ya, Lanjutkan',
    this.isDanger = false,
    this.height = 152,
    this.onSubmit,
  });

  final String title;
  final String message;
  final String btnSubmitText;
  final bool isDanger;
  final double height;
  final void Function()? onSubmit;

  @override
  Widget build(BuildContext context) {
    return ButtomSheetCavas(
      title: title,
      height: height,
      child: Column(
        children: [
          MSpacing(
            level: SpacingLevel.l2,
            child: MText(
              text: message,
              level: MTextLevel.sm,
              align: TextAlign.center,
              color: MColors.dark.l5,
            ),
          ),
          ButtonBackOrSubmitForm(
            withoutHorizontalPadding: true,
            textSubmit: btnSubmitText,
            textBack: 'Kembali',
            onSubmit: onSubmit,
            isDanger: isDanger,
          ),
        ],
      ),
    );
  }
}
