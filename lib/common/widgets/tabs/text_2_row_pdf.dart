import 'dart:math';

import 'package:flutter/material.dart';
import 'package:trustmedis_careezy/common/widgets/spacing/m_spacing.dart';
import 'package:trustmedis_careezy/common/widgets/spacing/m_spacing_gap.dart';
import 'package:trustmedis_careezy/common/widgets/spacing/models/m_spacing_model.dart';
import 'package:trustmedis_careezy/common/widgets/typography/m_text.dart';
import 'package:trustmedis_careezy/common/widgets/typography/models/m_text_model.dart';
import 'package:trustmedis_careezy/common/widgets/typography/models/typography_model.dart';
import 'package:trustmedis_careezy/styles/m_colors.dart';
import 'package:skeletonizer/skeletonizer.dart';
import 'package:url_launcher/url_launcher.dart';

class Text2RowPdf extends StatelessWidget {
  const Text2RowPdf({
    super.key,
    required this.title,
    this.url,
    this.name,
    this.isLoading = false,
  });

  final String title;
  final String? url;
  final String? name;
  final bool isLoading;

  @override
  Widget build(BuildContext context) {
    return MSpacing(
      level: SpacingLevel.l1,
      symmetric: MSpacingType.vertical,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Skeleton.replace(
            replacement: Bone.text(words: Random.secure().nextInt(2) + 2),
            child: MText(
              text: title,
              level: MTextLevel.xs,
              color: MColors.dark.l5,
            ),
          ),
          const MSpacingGap(
            level: SpacingLevel.l1,
          ),
          Skeleton.replace(
            replacement: Bone.text(words: Random.secure().nextInt(2) + 4),
            child: InkWell(
              onTap: () async {
                if (url == null) {
                  return;
                }

                Uri uri = Uri.parse(
                    'https://docs.google.com/gview?embedded=true&zoom=fit&url=${Uri.encodeComponent(url!)}');

                await launchUrl(
                  uri,
                  mode: LaunchMode.inAppBrowserView,
                ); // Fit and hide toolbar
              },
              child: MText(
                text: name ?? '-',
                level: MTextLevel.sm,
                color:
                    name != null ? MColors.blueIHC.l5 : typographyDefaultColor,
                isBold: true,
                maxLines: 1,
              ),
            ),
          ),
          const MSpacingGap(
            level: SpacingLevel.l0,
          ),
        ],
      ),
    );
  }
}
