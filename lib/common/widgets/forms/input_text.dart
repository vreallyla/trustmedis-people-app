import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:trustmedis_careezy/common/constants/assets.dart';
import 'package:trustmedis_careezy/common/utils/current_format.dart';
import 'package:trustmedis_careezy/common/widgets/forms/widgets/input_canvas.dart';
import 'package:trustmedis_careezy/common/widgets/forms/widgets/input_capt.dart';
import 'package:trustmedis_careezy/common/widgets/forms/widgets/input_desc.dart';
import 'package:trustmedis_careezy/common/widgets/forms/widgets/input_label.dart';
import 'package:trustmedis_careezy/common/widgets/forms/widgets/input_message.dart';
import 'package:trustmedis_careezy/common/widgets/forms/widgets/input_space.dart';
import 'package:trustmedis_careezy/common/widgets/typography/models/m_text_model.dart';
import 'package:trustmedis_careezy/styles/m_colors.dart';

import '../../utils/form_helpers.dart';

enum InputTextType { text, number, money }

enum InputTextRules { email, required }

class InputText extends StatefulWidget {
  const InputText({
    super.key,
    required this.controller,
    required this.label,
    this.descText,
    this.captText,
    this.hideCaptWhileError = false,
    this.autofocus = false,
    this.disabled = false,
    this.isSmall = false,
    this.hideLabel = false,
    this.placeholder,
    this.onSubmitted,
    this.onChanged,
    this.textInputAction = TextInputAction.done,
    this.withoutEnterSpace = false,
    this.obscureText = false,
    this.prefixIcon,
    this.prefixErrorIcon,
    this.suffixIcon,
    this.suffixErrorIcon,
    this.formHelpers,
    required this.name,
    this.min,
    this.max,
    this.maxDecimal,
    this.type = InputTextType.text,
    this.rules = const [],
    this.validateCustom = const {},
  });

  final TextEditingController controller;
  final String label;
  final String? descText;
  final String? captText;
  final String? placeholder;

  final Map<String, bool Function(String)> validateCustom;
  final bool disabled;
  final bool hideCaptWhileError;
  final bool autofocus;
  final bool isSmall;
  final bool hideLabel;
  final bool obscureText;
  final bool withoutEnterSpace;
  final TextInputAction textInputAction;
  final Widget? prefixIcon;
  final Widget? prefixErrorIcon;
  final Widget? suffixIcon;
  final Widget? suffixErrorIcon;
  final FormHelpers? formHelpers;

  final List<InputTextRules> rules;
  final InputTextType type;
  final num? min;
  final num? max;
  final int? maxDecimal;

  final String name;

  final void Function(String)? onSubmitted;
  final void Function(String)? onChanged;

  @override
  State<InputText> createState() => _InputTextState();
}

class _InputTextState extends State<InputText> {
  List<String> messages = [];

  List<TextInputFormatter>? _formatter;

  bool showRemoveValueIcon = false;
  bool showPassword = false;
  bool isFocus = false;

  FocusNode focusNode = FocusNode();

  @override
  void initState() {
    // focus listener
    focusNode.addListener(() {
      setState(() {
        isFocus = focusNode.hasFocus;
      });
    });

    if (widget.type == InputTextType.money) {
      _formatter = [ThousandsFormatter()];
    }

    initValidate();

    super.initState();
  }

  @override
  void didUpdateWidget(covariant InputText oldWidget) {
    if (jsonEncode([
          oldWidget.rules.toString(),
        ]) !=
        jsonEncode([
          widget.rules.toString(),
        ])) {
      initValidate();
    }
    super.didUpdateWidget(oldWidget);
  }

  @override
  void dispose() {
    focusNode.dispose();

    super.dispose();
  }

  void initValidate() {
    Map<ValidateRuleType, dynamic> rules = {};

    if (widget.rules.contains(InputTextRules.required)) {
      rules = {ValidateRuleType.required: true};
    }

    if (widget.rules.contains(InputTextRules.email)) {
      rules = {
        ValidateRuleType.isEmail: true,
      };
    }

    if (widget.obscureText) {
      rules = {
        ...rules,
        ValidateRuleType.isPassword: true,
      };
    }

    if (widget.min != null) {
      rules = {
        ...rules,
        ValidateRuleType.min: widget.rules.contains(widget.maxDecimal != null)
            ? widget.min!.toDouble()
            : widget.min!.toInt(),
      };
    }

    if (widget.max != null) {
      rules = {
        ...rules,
        ValidateRuleType.max: widget.rules.contains(widget.maxDecimal != null)
            ? widget.max!.toDouble()
            : widget.max!.toInt(),
      };
    }

    // init
    if (widget.formHelpers != null) {
      widget.formHelpers!.initValidate(ValidateRules(
        name: widget.name,
        label: widget.label.toLowerCase(),
        type: (widget.type) == InputTextType.number
            ? ValidateType.number
            : (widget.type) == InputTextType.money
                ? ValidateType.money
                : ValidateType.text,
        rules: rules,
      ));
    }
  }

  Widget? getSuffixIcon() {
    if (widget.suffixIcon != null) return widget.suffixIcon;

    if (widget.obscureText) {
      return IconButton(
        onPressed: onShowPassword,
        padding: EdgeInsets.zero,
        icon: SvgPicture.asset(
          !showPassword ? Assets.passwordHide : Assets.passwordShow,
          width: widget.isSmall ? 14 : 20,
        ),
      );
    }

    if (!widget.rules.contains(InputTextRules.required) &&
        showRemoveValueIcon) {
      return IconButton(
        onPressed: removeVal,
        padding: EdgeInsets.zero,
        icon: SvgPicture.asset(
          Assets.iconTimes,
          width: widget.isSmall ? 14 : 20,
        ),
      );
    }

    return null;
  }

  void onShowPassword() {
    setState(() {
      showPassword = !showPassword;
    });
  }

  void onChanged(String val) {
    if (val.isNotEmpty) {
      if (!showRemoveValueIcon) {
        setState(() {
          showRemoveValueIcon = true;
        });
      }
    } else {
      if (showRemoveValueIcon) {
        setState(() {
          showRemoveValueIcon = false;
        });
      }
    }

    if (isFocus) addValidate();

    if (widget.onChanged != null) widget.onChanged!(val);
  }

  void addValidate() {
    final helpers = widget.formHelpers;
    final childKey = widget.name;

    // exc validate not init
    if (helpers == null) return;

    widget.formHelpers!.checkValidateMessage(childKey);
  }

  void removeVal() {
    onChanged('');
    widget.controller.clear();
    setState(() {
      showRemoveValueIcon = false;
    });

    if (widget.onSubmitted != null) widget.onSubmitted!('');
  }

  TextInputType keyboardType() {
    if (widget.type == InputTextType.money) return TextInputType.datetime;

    if (widget.type == InputTextType.text &&
        widget.rules.contains(InputTextRules.email)) {
      return TextInputType.emailAddress;
    }
    if (widget.type == InputTextType.number) {
      return TextInputType.number;
    }
    return TextInputType.text;
  }

  bool hasValidateError() =>
      (widget.formHelpers?.getValidateMessage(widget.name).length ?? 0) > 0;

  @override
  Widget build(BuildContext context) {
    final String childrenKey = widget.name;
    final helpers = widget.formHelpers;

    Widget input() => TextField(
          autofocus: widget.autofocus,
          inputFormatters: _formatter,
          focusNode: focusNode,
          enabled: !widget.disabled,
          onSubmitted: widget.onSubmitted,
          textInputAction: widget.textInputAction,
          keyboardType: keyboardType(),
          onChanged: onChanged,
          controller: widget.controller,
          obscureText: widget.obscureText && !showPassword,
          style: TextStyle(
            fontSize: widget.isSmall
                ? textProperties.data[MTextLevel.sm]!.fontSize
                : textProperties.data[MTextLevel.md]!.fontSize,
            // TEXT COLOR ->TYPING
            color: hasValidateError() ? MColors.red.l6 : Colors.black,
          ),
          decoration: (InputDecoration(
            prefixIcon: widget.prefixIcon != null
                ? IconButton(
                    onPressed: null,
                    icon: hasValidateError()
                        ? widget.prefixErrorIcon ?? widget.prefixIcon!
                        : widget.prefixIcon!,
                  )
                : null,
            suffixIcon: getSuffixIcon(),
            contentPadding:
                const EdgeInsets.symmetric(horizontal: 16, vertical: 5),
            filled: true,
            hintText: widget.placeholder,
            disabledBorder: OutlineInputBorder(
              borderRadius: const BorderRadius.all(Radius.circular(4)),
              borderSide: BorderSide(
                width: 1,
                color: hasValidateError() ? MColors.red.l6 : MColors.grey.l4,
              ),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: const BorderRadius.all(
                Radius.circular(4),
              ),
              borderSide: BorderSide(
                width: 1,
                color: hasValidateError() ? MColors.red.l6 : MColors.primary.l4,
              ),
            ),
            helperStyle: TextStyle(color: MColors.grey.l6),
            hintStyle: TextStyle(
                color: hasValidateError() ? MColors.red.l6 : MColors.grey.l5),

            // labelStyle: TextStyle(color: Colors.amber),
            fillColor: widget.disabled ? MColors.grey.l1 : Colors.transparent,
            enabledBorder: OutlineInputBorder(
              borderRadius: const BorderRadius.all(Radius.circular(4)),
              borderSide: BorderSide(
                width: 1,
                color: hasValidateError() ? MColors.red.l6 : MColors.grey.l4,
              ),
            ),
          )),
          autocorrect: false,
        );

    Widget inputWithObx = Obx(
      () => input(),
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        InputLabel(
          label: widget.label,
          isRequired: widget.rules.contains(
            InputTextRules.required,
          ),
          hideLabel: widget.hideLabel,
        ),

        // DESCCRIPTION TEXT
        InputDesc(text: widget.descText),

        // INPUT
        InputCanvas(
          isSmall: widget.isSmall,
          child: helpers == null ? input() : inputWithObx,
        ),

        // CAPTION TEXT
        if (!(widget.hideCaptWhileError &&
            widget.captText != null &&
            helpers!.getValidateMessage(childrenKey).isNotEmpty))
          InputCapt(text: widget.captText),

        // MESSAGE ERROR
        InputMessage(helpers: helpers, childrenKey: childrenKey),

        // GAP
        InputSpace(withoutEnterSpace: widget.withoutEnterSpace)
      ],
    );
  }
}
