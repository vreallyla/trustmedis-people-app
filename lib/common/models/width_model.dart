enum WidthLevel { l0, l1, l2, l3, l4, l5, l6, l7, l8 }

class WidthModel {
  final Map<WidthLevel, double> widthRefs = {
    WidthLevel.l0: 4,
    WidthLevel.l1: 8,
    WidthLevel.l2: 16,
    WidthLevel.l3: 24,
    WidthLevel.l4: 32,
    WidthLevel.l5: 40,
    WidthLevel.l6: 48,
    WidthLevel.l7: 56,
    WidthLevel.l8: 64,
  };

  double get(WidthLevel level) => widthRefs[level]!;
}
