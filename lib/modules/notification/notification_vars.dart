import 'package:trustmedis_careezy/common/widgets/forms/button_group/input_button_group_model.dart';

abstract class NotificationLabel {
  static String dateStart = 'Tanggal Awal';
  static String dateEnd = 'Tanggal Akhir';
}

abstract class NotificationVars {
  static String title = 'Notifikasi';

  static String dateStart = 'dateStart';
  static String dateEnd = 'dateEnd';

  static List<InputButtonGroupModel> buttonGroupOpts = [
    InputButtonGroupModel(label: 'Daily', value: 'daily'),
    InputButtonGroupModel(label: 'Weekly', value: 'weekly'),
    InputButtonGroupModel(label: 'Monthly', value: 'monthly'),
  ];
}
