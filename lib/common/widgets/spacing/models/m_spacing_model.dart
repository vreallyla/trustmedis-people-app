enum MSpacingType {
  horizontal,
  vertical,
}

enum SpacingLevel {
  zero,
  l0,
  l0_5,
  l1,
  l1_5,
  l2,
  l2_5,
  l3,
  l4,
  l5,
  l6,
  l7,
  l8,
  l9,
  l10,
  l11,
  l12,
}

const Map<SpacingLevel, double> spacingList = {
  SpacingLevel.zero: 0,
  SpacingLevel.l0: 4,
  SpacingLevel.l0_5: 6,
  SpacingLevel.l1: 8,
  SpacingLevel.l1_5: 12,
  SpacingLevel.l2: 16,
  SpacingLevel.l2_5: 20,
  SpacingLevel.l3: 24,
  SpacingLevel.l4: 32,
  SpacingLevel.l5: 40,
  SpacingLevel.l6: 48,
  SpacingLevel.l7: 56,
  SpacingLevel.l8: 64,
  SpacingLevel.l9: 72,
  SpacingLevel.l10: 80,
  SpacingLevel.l11: 88,
  SpacingLevel.l12: 96,
};
