// ignore_for_file: unnecessary_null_comparison

import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:trustmedis_careezy/common/constants/assets.dart';
import 'package:trustmedis_careezy/common/utils/datetime_helpers.dart';
import 'package:trustmedis_careezy/common/utils/form_helpers.dart';
import 'package:trustmedis_careezy/common/widgets/forms/date/input_date_bottom_sheet.dart';

import 'package:trustmedis_careezy/common/widgets/forms/widgets/input_canvas.dart';
import 'package:trustmedis_careezy/common/widgets/forms/widgets/input_label.dart';
import 'package:trustmedis_careezy/common/widgets/forms/widgets/input_message.dart';
import 'package:trustmedis_careezy/common/widgets/forms/widgets/input_space.dart';
import 'package:trustmedis_careezy/common/widgets/typography/m_text.dart';
import 'package:trustmedis_careezy/common/widgets/typography/models/m_text_model.dart';
import 'package:trustmedis_careezy/styles/m_colors.dart';
import 'package:intl/intl.dart';

enum InputDateRules { required }

class InputDate extends StatefulWidget {
  const InputDate({
    super.key,
    required this.name,
    required this.label,
    this.disabled = false,
    this.withoutEnterSpace = false,
    this.withBottomSheet = false,
    this.isSmall = false,
    this.hideLabel = false,
    this.firstDate,
    this.lastDate,
    this.placeholder,
    this.formHelpers,
    required this.value,
    this.rules = const [],
  });

  final String name;
  final String label;
  final bool disabled;
  final bool withoutEnterSpace;
  final bool withBottomSheet;
  final bool isSmall;
  final bool hideLabel;
  final DateTime? firstDate;
  final DateTime? lastDate;
  final String? placeholder;
  final FormHelpers? formHelpers;
  final Rx<DateTime?> value;
  final List<InputDateRules> rules;

  @override
  State<InputDate> createState() => _InputDateState();
}

class _InputDateState extends State<InputDate> {
  @override
  void initState() {
    initValidate();
    super.initState();
  }

  void onResetValue() {
    addValidate();
    widget.value.value = null;
  }

  void initValidate() {
    Map<ValidateRuleType, dynamic> rules = {};

    if (widget.rules.contains(InputDateRules.required)) {
      rules = {ValidateRuleType.required: true};
    }

    // init
    if (widget.formHelpers != null) {
      widget.formHelpers!.initValidate(ValidateRules(
        name: widget.name,
        label: widget.label.toLowerCase(),
        type: ValidateType.date,
        rules: rules,
      ));
    }
  }

  @override
  void didUpdateWidget(covariant InputDate oldWidget) {
    if (jsonEncode([
          oldWidget.rules.toString(),
          oldWidget.firstDate.toString(),
          oldWidget.lastDate.toString(),
        ]) !=
        jsonEncode([
          widget.rules.toString(),
          widget.firstDate.toString(),
          widget.lastDate.toString(),
        ])) {
      initValidate();
    }

    super.didUpdateWidget(oldWidget);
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
    void onOpenDateBottomSheet() {
      Get.bottomSheet(
          InputDateBottomSheet(
            minDate: widget.firstDate,
            maxDate: widget.lastDate,
            initValue: widget.value.value,
            onSubmit: (DateTime date) {
              if (widget.formHelpers != null) {
                widget.formHelpers!.removeChildValidateByKey(widget.name);
              }
              widget.value.value = date;
            },
          ),
          isScrollControlled: true);
    }

    void onOpenDate() async {
      DateTime? datePick = await showDatePicker(
        initialDate: widget.value.value ??
            ((widget.firstDate != null &&
                    DateTime.now().isBefore(widget.firstDate!))
                ? widget.firstDate
                : DateTime(
                    DateTime.now().year,
                    DateTime.now().month,
                    DateTime.now().day,
                    0,
                    0,
                    0,
                  )),
        context: context,
        firstDate: widget.firstDate ?? DateTime(1945),
        builder: (context, child) {
          return Theme(
            data: Theme.of(context).copyWith(
              colorScheme: ColorScheme.light(
                primary: MColors.greenIHC.l6, // header background color
                onPrimary: MColors.dark.l6, // header text color
                onSurface: MColors.dark.l6, // body text color
              ),
              datePickerTheme: DatePickerThemeData(
                backgroundColor: Colors.white, // bg body
                dividerColor: MColors.dark.l0,
                headerBackgroundColor: Colors.white, // bg header
                headerForegroundColor: MColors.dark.l6, // text header
                surfaceTintColor: Colors.white, // bg body

                todayBackgroundColor:
                    const WidgetStatePropertyAll(Colors.transparent),
                todayBorder: const BorderSide(
                  width: 1,
                  color: Colors.red,
                ),

                todayForegroundColor:
                    WidgetStatePropertyAll(MColors.greenIHC.l6),
                rangePickerBackgroundColor: Colors.amber,
                rangeSelectionBackgroundColor: Colors.black,
                weekdayStyle: TextStyle(color: MColors.dark.l2),
                rangePickerHeaderBackgroundColor: Colors.black,
              ),
              textButtonTheme: TextButtonThemeData(
                style: TextButton.styleFrom(
                  foregroundColor: MColors.greenIHC.l6, // button text color
                ),
              ),
            ),
            child: child ?? const SizedBox(),
          );
        },
        lastDate: widget.lastDate ??
            DateTime(
              int.parse(
                    DateFormat.y().format(
                      DateTime.now(),
                    ),
                  ) +
                  3,
            ),
      );

      if (datePick != null) {
        widget.value.value = datePick;
      }
      addValidate();
    }

    Widget textInput() {
      return Obx(
        () => MText(
          text: widget.value.value is DateTime
              ? getCurrentDate(date: widget.value.value)
              : widget.placeholder ?? '',
          maxLines: 1,
          isElipsis: true,
          color: widget.value.value is DateTime
              ? Colors.black
              : widget.formHelpers != null &&
                      widget.formHelpers!
                          .getValidateMessage(widget.name)
                          .isNotEmpty
                  ? MColors.red.l6
                  : MColors.grey.l5,
          level: widget.isSmall ? MTextLevel.sm : MTextLevel.md,
        ),
      );
    }

    return Column(
      children: [
        InputLabel(
          label: widget.label,
          isRequired: widget.rules.contains(
            InputDateRules.required,
          ),
          hideLabel: widget.hideLabel,
        ),
        InputCanvas(
          isSmall: widget.isSmall,
          child: Obx(
            () => OutlinedButton(
                style: OutlinedButton.styleFrom(
                  backgroundColor: widget.disabled
                      ? MColors.grey.l1
                      : Colors.transparent, // Warna latar belakang
                  padding: const EdgeInsets.only(
                    left: 16,
                    right: 12,
                  ),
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
                onPressed: () {
                  if (widget.disabled) return;

                  widget.withBottomSheet
                      ? onOpenDateBottomSheet()
                      : onOpenDate();
                },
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
                        if (!widget.disabled) resetIcon(),
                        SvgPicture.asset(
                          Assets.inputDateSuffix,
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

  Widget resetIcon() {
    return !widget.rules.contains(InputDateRules.required) &&
            widget.value != null &&
            widget.value.value is DateTime
        ? IconButton(
            padding: EdgeInsets.zero,
            onPressed: () => onResetValue(),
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
