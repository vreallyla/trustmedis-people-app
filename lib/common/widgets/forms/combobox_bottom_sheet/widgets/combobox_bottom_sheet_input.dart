import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:trustmedis_careezy/common/constants/assets.dart';
import 'package:trustmedis_careezy/common/widgets/forms/combobox_bottom_sheet/input_combobox_bottom_sheet_controller.dart';
import 'package:trustmedis_careezy/common/widgets/forms/input_text.dart';

class ComboBoxBottomSheetInput extends StatelessWidget {
  const ComboBoxBottomSheetInput({
    super.key,
    this.placeholder = 'Search here',
    this.onFilter,
  });

  final String placeholder;
  final void Function(String val)? onFilter;

  @override
  Widget build(BuildContext context) {
    final c = Get.find<InputComboBoxBottomSheetController>();

    return InputText(
      hideLabel: true,
      formHelpers: c.formHelpers,
      name: InputComboBoxBottomSheetController.kSearch,
      prefixIcon: IconButton(
        onPressed: null,
        padding: EdgeInsets.zero,
        icon: SvgPicture.asset(
          Assets.iconSearch,
          width: 26,
        ),
      ),
      controller: c.formHelpers
          .getTextController(InputComboBoxBottomSheetController.kSearch),
      label: 'Search',
      placeholder: placeholder,
      textInputAction: TextInputAction.search,
      onChanged: onFilter,
    );
  }
}
