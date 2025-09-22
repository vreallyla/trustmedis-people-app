import 'package:flutter/material.dart';
import 'package:trustmedis_careezy/common/widgets/spacing/m_spacing_gap.dart';
import 'package:trustmedis_careezy/common/widgets/spacing/models/m_spacing_model.dart';
import 'package:trustmedis_careezy/styles/m_colors.dart';

enum InputCheckboxBoolLevel { xs, sm, md }

class InputCheckboxBool extends StatelessWidget {
  const InputCheckboxBool({
    super.key,
    required this.isChecked,
    this.disabled = false,
    this.level = InputCheckboxBoolLevel.md,
    required this.onChanges,
    required this.child,
  });

  final InputCheckboxBoolLevel level;
  final bool isChecked;
  final bool disabled;
  final void Function(bool) onChanges;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    double getLevel() {
      switch (level) {
        case InputCheckboxBoolLevel.xs:
          return 16;
        case InputCheckboxBoolLevel.sm:
          return 18;
        case InputCheckboxBoolLevel.md:
          return 24;
      }
    }

    return GestureDetector(
      onTap: () {
        if (disabled == true) return;

        onChanges(!isChecked);
      },
      child: Container(
        width: double.infinity,
        padding: EdgeInsets.only(bottom: spacingList[SpacingLevel.l1]!),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: getLevel(), // Ukuran checkbox
              height: getLevel(), // Ukuran checkbox
              decoration: BoxDecoration(
                color: isChecked
                    ? disabled
                        ? MColors.grey.l4
                        : MColors.primary.l6
                    : Colors.transparent, // Warna background
                borderRadius: BorderRadius.circular(4), // Sudut membulat
                border: Border.all(
                  color: isChecked
                      ? disabled
                          ? MColors.grey.l4
                          : MColors.primary.l6
                      : Colors.grey, // Warna border
                  width: 2, // Ketebalan border
                ),
              ),
              child: isChecked
                  ? Icon(
                      Icons.check, // Ikon centang
                      size: getLevel() - 4, // Ukuran ikon
                      color: Colors.white, // Warna ikon
                    )
                  : null,
            ),
            const MSpacingGap(
              symmetric: MSpacingType.horizontal,
              level: SpacingLevel.l1,
            ),
            Expanded(child: child)
          ],
        ),
      ),
    );
  }
}
