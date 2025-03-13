import 'package:trustmedis_careezy/common/widgets/buttons/button_primary.dart';
import 'package:trustmedis_careezy/common/widgets/typography/models/m_text_model.dart';

class ButtonVars {
  static double getHeight(ButtonLevel level) {
    return level == ButtonLevel.lg
        ? 50
        : level == ButtonLevel.md
            ? 40
            : 28;
  }

  static MTextLevel getfontSize(ButtonLevel level) {
    return level == ButtonLevel.lg
        ? MTextLevel.md
        : level == ButtonLevel.md
            ? MTextLevel.sm
            : MTextLevel.xs;
  }
}
