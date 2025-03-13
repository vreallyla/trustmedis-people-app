import 'package:get/get.dart';
import 'package:trustmedis_careezy/common/widgets/forms/combobox/models/combobox_model.dart';

class ShiftModel {
  static List<ComboBoxModel> data = [
    ComboBoxModel(value: 'pagi', label: 'Pagi'),
    ComboBoxModel(value: 'malam', label: 'Malam'),
  ];

  bool checkShiftValid(String value) {
    final ComboBoxModel? findData =
        data.firstWhereOrNull((element) => element.value == value);

    return findData is ComboBoxModel;
  }
}
