import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconify_design/iconify_design.dart';
import 'package:trustmedis_careezy/common/widgets/layouts/bottom_sheet_canvas.dart';
import 'package:trustmedis_careezy/common/widgets/spacing/m_spacing.dart';
import 'package:trustmedis_careezy/common/widgets/spacing/m_spacing_gap.dart';
import 'package:trustmedis_careezy/common/widgets/spacing/m_spacing_side.dart';
import 'package:trustmedis_careezy/common/widgets/spacing/models/m_spacing_model.dart';
import 'package:trustmedis_careezy/common/widgets/typography/m_text.dart';
import 'package:trustmedis_careezy/common/widgets/typography/models/m_text_model.dart';
import 'package:trustmedis_careezy/modules/main/screens/tabs/profile/profile_controller.dart';
import 'package:image_picker/image_picker.dart';
import 'package:trustmedis_careezy/styles/m_colors.dart';

class ProfilePhotoBottomSheet extends StatelessWidget {
  const ProfilePhotoBottomSheet({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<ProfileController>();

    return ButtomSheetCavas(
        title: 'Unggah File',
        height: 120,
        child: Column(
          children: [
            MSpacing(
              symmetric: MSpacingType.vertical,
              level: SpacingLevel.l1_5,
              child: InkWell(
                onTap: () => controller.onUpdateProfilePicture(
                  ImageSource.gallery,
                  context: context,
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    IconifyIcon(
                      icon: "tabler:photo",
                      color: MColors.grey.l5,
                    ),
                    const MSpacingGap(
                      level: SpacingLevel.l1_5,
                      symmetric: MSpacingType.horizontal,
                    ),
                    const MSpacingSide(
                      topLevel: SpacingLevel.l0,
                      child: MText(
                        text: 'Pilih dari Galeri',
                        level: MTextLevel.md,
                      ),
                    )
                  ],
                ),
              ),
            ),
            if (controller.imgPicker.supportsImageSource(ImageSource.camera))
              MSpacing(
                symmetric: MSpacingType.vertical,
                level: SpacingLevel.l1_5,
                child: InkWell(
                  onTap: () => controller.onUpdateProfilePicture(
                    ImageSource.camera,
                    context: context,
                  ),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      IconifyIcon(
                        icon: "tabler:camera",
                        color: MColors.grey.l5,
                      ),
                      const MSpacingGap(
                        level: SpacingLevel.l1_5,
                        symmetric: MSpacingType.horizontal,
                      ),
                      const MSpacingSide(
                        topLevel: SpacingLevel.l0,
                        child: MText(
                          text: 'Ambil dari Kamera',
                          level: MTextLevel.md,
                        ),
                      )
                    ],
                  ),
                ),
              ),
          ],
        ));
  }
}
