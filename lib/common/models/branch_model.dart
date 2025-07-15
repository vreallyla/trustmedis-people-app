import 'package:get/get.dart';
import 'package:trustmedis_careezy/common/widgets/forms/combobox/models/combobox_model.dart';

enum BranchEnum { his1, his2, his3, his4 }

class BranchModel {
  static List<ComboBoxModel> data = [
    ComboBoxModel(value: 'his1', label: 'HIS 1'),
    ComboBoxModel(value: 'his2', label: 'HIS 2'),
    ComboBoxModel(value: 'his3', label: 'HIS 3'),
    ComboBoxModel(value: 'his4', label: 'HIS 4'),
  ];

  String getLabel(String? value) {
    final find = data.firstWhereOrNull((e) => e.value == value);

    return find?.label ?? 'Tidak Terdaftar';
  }

  bool checkBranchValid(String value) {
    final ComboBoxModel? findData =
        data.firstWhereOrNull((element) => element.value == value);

    return findData is ComboBoxModel;
  }
}

class BranchOpts {
  final String value;
  final BranchEnum getEnum;

  BranchOpts({
    required this.value,
    required this.getEnum,
  });
}
