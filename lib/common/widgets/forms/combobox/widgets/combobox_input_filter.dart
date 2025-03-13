import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:trustmedis_careezy/common/constants/assets.dart';
import 'package:trustmedis_careezy/common/utils/form_helpers.dart';
import 'package:trustmedis_careezy/common/widgets/forms/combobox/controllers/combobox_controller.dart';
import 'package:trustmedis_careezy/common/widgets/forms/input_text.dart';

class ComboBoxInputFilter extends StatelessWidget {
  const ComboBoxInputFilter(
      {super.key,
      this.onChanged,
      required this.formHelpers,
      required this.hideSearchInput});

  final void Function(String)? onChanged;
  final FormHelpers? formHelpers;
  final bool hideSearchInput;

  @override
  Widget build(BuildContext context) {
    return hideSearchInput
        ? const SizedBox()
        : InputText(
            onChanged: onChanged,
            withoutEnterSpace: true,
            hideLabel: true,
            formHelpers: formHelpers,
            name: ComboBoxController.kSearch,
            prefixIcon: IconButton(
              onPressed: null,
              padding: EdgeInsets.zero,
              icon: SvgPicture.asset(
                Assets.iconSearch,
                width: 26,
              ),
            ),
            controller:
                formHelpers!.getTextController(ComboBoxController.kSearch),
            label: 'Search',
            textInputAction: TextInputAction.search,
          );
  }
}
