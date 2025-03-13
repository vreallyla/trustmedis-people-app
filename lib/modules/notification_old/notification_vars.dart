import 'package:trustmedis_careezy/common/widgets/forms/button_group/input_button_group_model.dart';

abstract class NotificationVars {
  static List<InputButtonGroupModel> buttonGroupOpts = [
    InputButtonGroupModel(label: 'Daily', value: 'daily'),
    InputButtonGroupModel(label: 'Weekly', value: 'weekly'),
    InputButtonGroupModel(label: 'Monthly', value: 'monthly'),
  ];
}
