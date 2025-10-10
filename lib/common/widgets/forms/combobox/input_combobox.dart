import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:trustmedis_careezy/common/constants/assets.dart';
import 'package:trustmedis_careezy/common/utils/form_helpers.dart';
import 'package:trustmedis_careezy/common/utils/keyboard_helpers.dart';
import 'package:trustmedis_careezy/common/widgets/forms/combobox/models/combobox_model.dart';
import 'package:trustmedis_careezy/common/widgets/forms/combobox/input_combobox_dialog.dart';
import 'package:trustmedis_careezy/common/widgets/forms/widgets/input_canvas.dart';
import 'package:trustmedis_careezy/common/widgets/forms/widgets/input_capt.dart';
import 'package:trustmedis_careezy/common/widgets/forms/widgets/input_desc.dart';
import 'package:trustmedis_careezy/common/widgets/forms/widgets/input_label.dart';
import 'package:trustmedis_careezy/common/widgets/forms/widgets/input_message.dart';
import 'package:trustmedis_careezy/common/widgets/forms/widgets/input_space.dart';
import 'package:trustmedis_careezy/common/widgets/typography/m_text.dart';
import 'package:trustmedis_careezy/common/widgets/typography/models/m_text_model.dart';
import 'package:trustmedis_careezy/styles/m_colors.dart';

enum InputComboBoxRules { required }

// todo:: overflow choose data, bottom sheet mode
class InputComboBox extends StatefulWidget {
  const InputComboBox({
    super.key,
    this.isSmall = false,
    this.enabled = true,
    this.hideSearchInput = false,
    this.isMulti = false,
    this.hideLabel = false,
    this.withoutEnterSpace = false,
    required this.name,
    required this.label,
    this.descText,
    this.captText,
    this.formHelpers,
    this.placeholder,
    this.values,
    this.data = const [],
    this.rules = const [],
    this.onFilter,
    this.onChanges,
    this.min,
    this.max,
    this.prefixIcon,
    this.prefixErrorIcon,
  });

  final String name;
  final String label;
  final String? descText;
  final String? captText;
  final bool withoutEnterSpace;
  final bool enabled;
  final bool hideSearchInput;
  final bool isSmall;
  final bool isMulti;
  final bool hideLabel;
  final int? min;
  final int? max;
  final String? placeholder;
  final FormHelpers? formHelpers;
  final RxList<ComboBoxModel>? values;
  final List<ComboBoxModel> data;
  final List<InputComboBoxRules> rules;
  final Widget? prefixIcon;
  final Widget? prefixErrorIcon;
  final Future<List<ComboBoxModel>> Function(
      String searchValue, List<ComboBoxModel>)? onFilter;
  final void Function(List<ComboBoxModel> data)? onChanges;

  @override
  State<InputComboBox> createState() => _InputComboBoxState();
}

class _InputComboBoxState extends State<InputComboBox> {
  @override
  void initState() {
    initValidate();
    super.initState();
  }

  @override
  void didUpdateWidget(covariant InputComboBox oldWidget) {
    if (jsonEncode([
          oldWidget.rules.toString(),
          oldWidget.min.toString(),
          oldWidget.max.toString(),
          oldWidget.isMulti.toString()
        ]) !=
        jsonEncode([
          widget.rules.toString(),
          widget.min.toString(),
          widget.max.toString(),
          widget.isMulti.toString(),
        ])) {
      initValidate();
    }

    super.didUpdateWidget(oldWidget);
  }

  void onOpenComboBox() {
    closeKeyboard();
    if (!widget.enabled) return;
    Get.dialog(InputComboBoxDialog(
      name: widget.name,
      label: widget.label,
      hideSearchInput: widget.hideSearchInput,
      formHelpers: widget.formHelpers,
      isMulti: widget.isMulti,
      placeholder: widget.placeholder,
      values: widget.values,
      data: widget.data,
      onFilter: widget.onFilter,
      onChanges: widget.onChanges,
    ));
  }

  void initValidate() {
    Map<ValidateRuleType, dynamic> rules = {};

    if (widget.rules.contains(InputComboBoxRules.required)) {
      rules = {ValidateRuleType.required: true};
    }

    if (widget.isMulti && widget.min != null) {
      rules = {
        ...rules,
        ValidateRuleType.min: widget.min!.toInt(),
      };
    }

    if (widget.isMulti && widget.max != null) {
      rules = {
        ...rules,
        ValidateRuleType.max: widget.max!.toInt(),
      };
    }

    // init
    if (widget.formHelpers != null) {
      widget.formHelpers!.initValidate(ValidateRules(
        name: widget.name,
        label: widget.label.toLowerCase(),
        type: ValidateType.combobox,
        rules: rules,
      ));
    }
  }

  void onResetValue() {
    if (widget.values == null) return;
    widget.values!.value = [];
    addValidate();
  }

  void addValidate() {
    final helpers = widget.formHelpers;
    final childKey = widget.name;

    // exc validate not init
    if (helpers == null) return;

    widget.formHelpers!.checkValidateMessage(childKey);
  }

  bool hasValidateError() =>
      (widget.formHelpers?.getValidateMessage(widget.name).length ?? 0) > 0;

  @override
  Widget build(BuildContext context) {
    Widget textInput() {
      return Obx(() => MText(
            text: widget.values != null && widget.values!.isNotEmpty
                ? widget.values!.map((e) => e.label).join(', ')
                : widget.placeholder ?? '',
            level: widget.isSmall ? MTextLevel.sm : MTextLevel.md,
            color: hasValidateError()
                ? MColors.red.l6
                : (widget.values != null && widget.values!.isNotEmpty
                    ? Colors.black
                    : MColors.grey.l5),
          ));
    }

    return Column(
      children: [
        InputLabel(
          label: widget.label,
          isRequired: widget.rules.contains(
            InputComboBoxRules.required,
          ),
          hideLabel: widget.hideLabel,
        ),
        // DESCCRIPTION TEXT
        InputDesc(text: widget.descText),
        InputCanvas(
          isSmall: widget.isSmall,
          child: widget.formHelpers != null
              ? Obx(() => inputBondary(textInput))
              : inputBondary(textInput),
        ),
        // CAPTION TEXT
        InputCapt(text: widget.captText),
        InputMessage(helpers: widget.formHelpers, childrenKey: widget.name),
        InputSpace(withoutEnterSpace: widget.withoutEnterSpace)
      ],
    );
  }

  OutlinedButton inputBondary(Widget Function() textInput) {
    return OutlinedButton(
        style: OutlinedButton.styleFrom(
          backgroundColor: !widget.enabled ? MColors.grey.l2 : Colors.white,
          padding: EdgeInsets.only(
            left: widget.prefixIcon != null ? 16 : 20,
            right: 16,
          ),
          side: BorderSide(
            width: 1.5,
            color: widget.formHelpers != null &&
                    widget.formHelpers!.getValidateMessage(widget.name).isEmpty
                ? MColors.grey.l4
                : MColors.red.l4,
          ),
          shape: const RoundedRectangleBorder(
            borderRadius: BorderRadius.all(
              Radius.circular(4),
            ),
          ),
        ),
        onPressed: !widget.enabled ? null : onOpenComboBox,
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            widget.prefixIcon != null
                ? Container(
                    alignment: Alignment.centerLeft,
                    width: 34,
                    child: hasValidateError()
                        ? widget.prefixErrorIcon ?? widget.prefixIcon!
                        : widget.prefixIcon!)
                : const SizedBox(),
            Expanded(
              child: SingleChildScrollView(
                scrollDirection: Axis.vertical,
                child: textInput(),
                // child: Text('asd'),
              ),
            ),
            Row(
              children: [
                resetIcon(),
                SvgPicture.asset(
                  Assets.inputComboBoxSuffix,
                  width: widget.isSmall ? 16 : 26,
                ),
              ],
            ),
          ],
        ));
  }

  Widget resetIcon() {
    return !widget.rules.contains(InputComboBoxRules.required) &&
            (widget.values != null && widget.values!.isNotEmpty)
        ? IconButton(
            padding: EdgeInsets.zero,
            onPressed: onResetValue,
            icon: SvgPicture.asset(
              Assets.iconTimes,
              width: widget.isSmall ? 14 : 20,
            ),
          )
        : const SizedBox(
            width: 8,
          );
  }
}
