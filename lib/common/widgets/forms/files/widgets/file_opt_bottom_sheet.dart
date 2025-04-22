import 'package:flutter/material.dart';
import 'package:iconify_design/iconify_design.dart';
import 'package:image_picker/image_picker.dart';
import 'package:trustmedis_careezy/common/widgets/layouts/bottom_sheet_canvas.dart';
import 'package:trustmedis_careezy/common/widgets/spacing/m_spacing.dart';
import 'package:trustmedis_careezy/common/widgets/spacing/m_spacing_gap.dart';
import 'package:trustmedis_careezy/common/widgets/spacing/models/m_spacing_model.dart';
import 'package:trustmedis_careezy/common/widgets/typography/m_text.dart';
import 'package:trustmedis_careezy/common/widgets/typography/models/m_text_model.dart';
import 'package:trustmedis_careezy/styles/m_colors.dart';

class FileOptBottomSheet extends StatelessWidget {
  const FileOptBottomSheet({
    super.key,
    required this.onUpdateValues,
  });

  final void Function(ImageSource source) onUpdateValues;

  @override
  Widget build(BuildContext context) {
    return ButtomSheetCavas(
      title: 'Unggah File',
      height: 136,
      child: Column(
        children: [
          InkWell(
            onTap: () => onUpdateValues(ImageSource.gallery),
            child: Container(
              color: MColors.grey.l0,
              child: MSpacing(
                level: SpacingLevel.l1_5,
                child: Row(
                  children: [
                    IconifyIcon(
                      icon: 'tabler:photo',
                      color: MColors.dark.l9,
                    ),
                    const MSpacingGap(
                      symmetric: MSpacingType.horizontal,
                      level: SpacingLevel.l1_5,
                    ),
                    const MText(
                      text: 'Pilih dari Galeri',
                      level: MTextLevel.md,
                    ),
                  ],
                ),
              ),
            ),
          ),
          const MSpacingGap(
            level: SpacingLevel.l1_5,
          ),
          InkWell(
            onTap: () => onUpdateValues(ImageSource.camera),
            child: Container(
              color: MColors.grey.l0,
              child: MSpacing(
                level: SpacingLevel.l1_5,
                child: Row(
                  children: [
                    IconifyIcon(
                      icon: 'tabler:camera',
                      color: MColors.dark.l9,
                    ),
                    const MSpacingGap(
                      symmetric: MSpacingType.horizontal,
                      level: SpacingLevel.l1_5,
                    ),
                    const MText(
                      text: 'Ambil dari Kamera',
                      level: MTextLevel.md,
                    ),
                  ],
                ),
              ),
            ),
          )
        ],
      ),
    );
  }
}
