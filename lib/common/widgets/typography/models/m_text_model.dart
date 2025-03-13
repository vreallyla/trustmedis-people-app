import 'package:trustmedis_careezy/common/widgets/typography/models/typography_model.dart';

enum MTextLevel {
  xxxs,
  xxs,
  xs,
  sm,
  md,
  lg,
  xl,
}

final TypographyDefaultList<MTextLevel> textProperties =
    TypographyDefaultList(data: {
  MTextLevel.xxxs: TypographyValueModel(
    fontSize: 8,
    lineHeight: 0.875,
  ),
  MTextLevel.xxs: TypographyValueModel(
    fontSize: 10,
    lineHeight: 1.2,
  ),
  MTextLevel.xs: TypographyValueModel(
    fontSize: 12,
    lineHeight: 1.16,
  ),
  MTextLevel.sm: TypographyValueModel(
    fontSize: 14,
    lineHeight: 1.14,
  ),
  MTextLevel.md: TypographyValueModel(
    fontSize: 16,
    lineHeight: 1.14,
  ),
  MTextLevel.lg: TypographyValueModel(
    fontSize: 18,
    lineHeight: 1.11,
  ),
  MTextLevel.xl: TypographyValueModel(
    fontSize: 20,
    lineHeight: 1.2,
  ),
});
