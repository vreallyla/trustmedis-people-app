import 'package:flutter/material.dart';
import 'package:trustmedis_careezy/common/widgets/typography/models/typography_model.dart';

enum MTextHeadingLevel { l1, l2, l3, l4, l5, l6 }

const FontWeight headingFontWeight = FontWeight.bold;

final TypographyDefaultList<MTextHeadingLevel> headingProperties =
    TypographyDefaultList(data: {
  MTextHeadingLevel.l1: TypographyValueModel(
      fontSize: 40, lineHeight: 1.2, fontWeight: headingFontWeight),
  MTextHeadingLevel.l2: TypographyValueModel(
      fontSize: 32, lineHeight: 1.35, fontWeight: headingFontWeight),
  MTextHeadingLevel.l3: TypographyValueModel(
      fontSize: 24, lineHeight: 1.33, fontWeight: headingFontWeight),
  MTextHeadingLevel.l4: TypographyValueModel(
      fontSize: 18, lineHeight: 1.2, fontWeight: headingFontWeight),
  MTextHeadingLevel.l5: TypographyValueModel(
      fontSize: 16, lineHeight: 1.25, fontWeight: headingFontWeight),
  MTextHeadingLevel.l6: TypographyValueModel(
      fontSize: 12, lineHeight: 1.33, fontWeight: headingFontWeight),
});
