import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:trustmedis_careezy/common/constants/assets.dart';
import 'package:trustmedis_careezy/common/utils/form_helpers.dart';
import 'package:trustmedis_careezy/common/widgets/forms/time/input_time_bottom_sheet.dart';
import 'package:trustmedis_careezy/common/widgets/forms/widgets/input_canvas.dart';
import 'package:trustmedis_careezy/common/widgets/forms/widgets/input_label.dart';
import 'package:trustmedis_careezy/common/widgets/forms/widgets/input_message.dart';
import 'package:trustmedis_careezy/common/widgets/forms/widgets/input_space.dart';
import 'package:trustmedis_careezy/styles/m_colors.dart';

enum InputTimeRules { required }

class InputTime extends StatefulWidget {
  const InputTime({
    super.key,
    required this.name,
    required this.label,
    this.withoutEnterSpace = false,
    this.withBottomSheet = false,
    this.isSmall = false,
    this.hideLabel = false,
    this.disabled = false,
    this.placeholder,
    this.formHelpers,
    this.minTime,
    this.maxTime,
    required this.value,
    this.rules = const [],
  });

  final String name;
  final bool disabled;
  final String label;
  final bool withoutEnterSpace;
  final bool withBottomSheet;
  final bool isSmall;
  final bool hideLabel;
  final String? placeholder;
  final FormHelpers? formHelpers;
  final Rx<TimeOfDay?> value;
  final TimeOfDay? minTime;
  final TimeOfDay? maxTime;
  final List<InputTimeRules> rules;

  @override
  State<InputTime> createState() => _InputTimeState();
}

class _InputTimeState extends State<InputTime> {
  @override
  void initState() {
    initValidate();
    super.initState();
  }

  @override
  void didUpdateWidget(covariant InputTime oldWidget) {
    if (jsonEncode([
          oldWidget.rules.toString(),
        ]) !=
        jsonEncode([
          widget.rules.toString(),
        ])) {
      initValidate();
    }

    // TODO: implement didUpdateWidget
    super.didUpdateWidget(oldWidget);
  }

  void initValidate() {
    Map<ValidateRuleType, dynamic> rules = {};

    if (widget.rules.contains(InputTimeRules.required)) {
      rules = {ValidateRuleType.required: true};
    }

    // init
    if (widget.formHelpers != null) {
      widget.formHelpers!.initValidate(ValidateRules(
        name: widget.name,
        label: widget.label.toLowerCase(),
        type: ValidateType.time,
        rules: rules,
      ));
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
    final double fontSize = widget.isSmall ? 14 : 16;

    void onOpenDateBottomSheet() {
      Get.bottomSheet(
        InputTimeBottomSheet(
          minDate: widget.minTime,
          maxDate: widget.maxTime,
          initValue: widget.value.value,
          onSubmit: (TimeOfDay time) {
            if (widget.formHelpers != null) {
              widget.formHelpers!.removeChildValidateByKey(widget.name);
            }
            widget.value.value = time;
          },
        ),
        isScrollControlled: true,
      );
    }

    void onOpenTimePicker() async {
      final selectedTime = await showTimePicker(
        initialTime: widget.value.value ?? TimeOfDay.now(),
        context: context,
      );

      if (selectedTime is TimeOfDay) {
        widget.value.value = selectedTime;
      }
      addValidate();
    }

    void onResetValue() {
      widget.value.value = null;
      addValidate();
    }

    Widget textInput() {
      return Obx(
        () => Text(
          widget.value.value != null
              ? widget.value.value!.format(context)
              : widget.placeholder ?? '',
          maxLines: 1,
          softWrap: false,
          overflow: TextOverflow.clip,
          style: TextStyle(
            fontSize: fontSize,
            color: widget.value.value != null
                ? Colors.black
                : widget.formHelpers != null &&
                        widget.formHelpers!
                            .getValidateMessage(widget.name)
                            .isNotEmpty
                    ? MColors.red.l6
                    : MColors.grey.l6,
          ),
        ),
      );
    }

    return Column(
      children: [
        InputLabel(
          label: widget.label,
          isRequired: widget.rules.contains(
            InputTimeRules.required,
          ),
          hideLabel: widget.hideLabel,
        ),
        Obx(
          () => InputCanvas(
            isSmall: widget.isSmall,
            child: OutlinedButton(
                style: OutlinedButton.styleFrom(
                  padding: const EdgeInsets.only(
                    left: 16,
                    right: 12,
                  ),
                  backgroundColor:
                      widget.disabled ? MColors.grey.l1 : Colors.white,
                  side: BorderSide(
                    width: 1,
                    color: widget.formHelpers != null &&
                            widget.formHelpers!
                                .getValidateMessage(widget.name)
                                .isNotEmpty
                        ? MColors.red.l6
                        : MColors.grey.l4,
                  ),
                  shape: const RoundedRectangleBorder(
                    borderRadius: BorderRadius.all(
                      Radius.circular(4),
                    ),
                  ),
                ),
                onPressed: widget.disabled
                    ? null
                    : (widget.withBottomSheet
                        ? onOpenDateBottomSheet
                        : onOpenTimePicker),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: SingleChildScrollView(
                        scrollDirection: Axis.vertical,
                        child: textInput(),
                      ),
                    ),
                    Row(
                      children: [
                        resetIcon(onResetValue),
                        SvgPicture.asset(
                          Assets.inputTimeSuffix,
                          width: widget.isSmall ? 16 : 26,
                        ),
                      ],
                    ),
                  ],
                )),
          ),
        ),
        InputMessage(helpers: widget.formHelpers, childrenKey: widget.name),
        InputSpace(withoutEnterSpace: widget.withoutEnterSpace),
      ],
    );
  }

  Widget resetIcon(void Function() onResetValue) {
    return !widget.rules.contains(InputTimeRules.required) &&
            (widget.value.value != null)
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
