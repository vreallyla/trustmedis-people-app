import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:trustmedis_careezy/common/utils/form_helpers.dart';
import 'package:trustmedis_careezy/common/widgets/forms/button_group/input_button_group_model.dart';
import 'package:trustmedis_careezy/common/widgets/forms/widgets/input_label.dart';
import 'package:trustmedis_careezy/common/widgets/forms/widgets/input_message.dart';
import 'package:trustmedis_careezy/common/widgets/forms/widgets/input_space.dart';
import 'package:trustmedis_careezy/common/widgets/spacing/m_spacing_side.dart';
import 'package:trustmedis_careezy/common/widgets/spacing/models/m_spacing_model.dart';
import 'package:trustmedis_careezy/common/widgets/typography/m_text.dart';
import 'package:trustmedis_careezy/common/widgets/typography/models/m_text_model.dart';

import 'package:trustmedis_careezy/styles/m_colors.dart';

enum ButtonGroupRules { required }

class InputButtonGroup extends StatefulWidget {
  const InputButtonGroup({
    super.key,
    required this.label,
    required this.name,
    required this.data,
    this.hideLabel = false,
    required this.values,
    this.isSingle = false,
    this.minOneSelected = false,
    this.withoutEnterSpace = false,
    this.formHelpers,
    this.onChanged,
    this.rules = const [],
    this.min,
    this.max,
  });

  final List<InputButtonGroupModel> data;
  final bool hideLabel;
  final RxList<String> values;
  final bool isSingle;
  final bool minOneSelected;
  final bool withoutEnterSpace;
  final String label;
  final String name;
  final FormHelpers? formHelpers;
  final void Function(List<String>)? onChanged;

  final List<ButtonGroupRules> rules;
  final num? min;
  final num? max;

  @override
  State<InputButtonGroup> createState() => _InputButtonGroupState();
}

class _InputButtonGroupState extends State<InputButtonGroup> {
  List<String> valuesChanged = [];

  @override
  void initState() {
    initValidate();
    super.initState();
  }

  @override
  void didUpdateWidget(covariant InputButtonGroup oldWidget) {
    if (jsonEncode([
          oldWidget.rules.toString(),
          oldWidget.min.toString(),
          oldWidget.max.toString(),
          oldWidget.isSingle.toString(),
        ]) !=
        jsonEncode([
          widget.rules.toString(),
          widget.min.toString(),
          widget.max.toString(),
          widget.isSingle.toString(),
        ])) {
      initValidate();
    }

    // TODO: implement didUpdateWidget
    super.didUpdateWidget(oldWidget);
  }

  void initValidate() {
    Map<ValidateRuleType, dynamic> rules = {};

    if (widget.rules.contains(ButtonGroupRules.required)) {
      rules = {ValidateRuleType.required: true};
    }

    if (!widget.isSingle && widget.min != null) {
      rules = {
        ...rules,
        ValidateRuleType.min: widget.min!.toInt(),
      };
    }

    if (widget.max != null) {
      rules = {
        ...rules,
        ValidateRuleType.max: widget.max!.toInt(),
      };
    }

    // init
    if (widget.formHelpers != null) {
      widget.formHelpers!.initValidate(ValidateRules(
        name: widget.name,
        type: ValidateType.buttonGroup,
        rules: rules,
      ));
    }
  }

  void onTap(String value) {
    // ignore: invalid_use_of_protected_member
    List<String> repValue = widget.values.value;

    if (widget.isSingle) {
      if (repValue.contains(value) && !widget.minOneSelected) {
        repValue = [];
      } else if (!repValue.contains(value)) {
        repValue = [value];
      }
    } else {
      if (!repValue.contains(value)) {
        repValue = [...repValue, value];
      } else if ((repValue.length == 1 && !widget.minOneSelected) ||
          repValue.length > 1) {
        repValue = repValue.where((dt) => dt != value).toList();
      }
    }

    if (jsonEncode(widget.values) != jsonEncode(repValue)) {
      if (widget.formHelpers != null) {
        widget.formHelpers!.onChangeButtonGroupValues(widget.name, repValue);
      }
      if (widget.onChanged != null) {
        widget.onChanged!(repValue);
      }

      addValidate();
    }
  }

  void addValidate() {
    final helpers = widget.formHelpers;
    final childKey = widget.name;

    // exc validate not init
    if (helpers == null) return;

    widget.formHelpers!.checkValidateMessage(childKey);
  }

  @override
  Widget build(BuildContext context) {
    List<Widget> opts() {
      return widget.data
          .map(
            (e) => MSpacingSide(
              rightLevel: SpacingLevel.l1,
              child: TextButton(
                style: TextButton.styleFrom(
                  padding: EdgeInsets.zero,
                  minimumSize: const Size(0, 0),
                ),
                onPressed: () => onTap(e.value),
                child: buttonComponent(e),
              ),
            ),
          )
          .toList();
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        InputLabel(
          label: widget.label,
          isRequired: widget.rules.contains(
            ButtonGroupRules.required,
          ),
          hideLabel: widget.hideLabel,
        ),
        Wrap(
          children: [...List.generate(opts().length, (index) => opts()[index])],
        ),
        InputMessage(helpers: widget.formHelpers, childrenKey: widget.name),
        InputSpace(withoutEnterSpace: widget.withoutEnterSpace),
      ],
    );
  }

  Widget buttonComponent(InputButtonGroupModel e) {
    return Obx(
      () => Container(
        decoration: BoxDecoration(
          border: Border.all(
            color: widget.values.contains(e.value)
                ? MColors.secondary.l6
                : MColors.grey.l4,
          ),
          color: widget.values.contains(e.value)
              ? MColors.secondary.l6
              : Colors.transparent,
          borderRadius: const BorderRadius.all(
            Radius.circular(4),
          ),
        ),
        child: MSpacingSide(
          topLevel: SpacingLevel.l0,
          bottomLevel: SpacingLevel.l0,
          leftLevel: SpacingLevel.l1,
          rightLevel: SpacingLevel.l1,
          child: MText(
            text: e.label,
            level: MTextLevel.xs,
            color: widget.values.contains(e.value)
                ? Colors.white
                : MColors.dark.l6,
          ),
        ),
      ),
    );
  }
}
