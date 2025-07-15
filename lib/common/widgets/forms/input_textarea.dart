import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:trustmedis_careezy/common/constants/assets.dart';
import 'package:trustmedis_careezy/common/widgets/forms/widgets/input_canvas.dart';
import 'package:trustmedis_careezy/common/widgets/forms/widgets/input_capt.dart';
import 'package:trustmedis_careezy/common/widgets/forms/widgets/input_desc.dart';
import 'package:trustmedis_careezy/common/widgets/forms/widgets/input_label.dart';
import 'package:trustmedis_careezy/common/widgets/forms/widgets/input_message.dart';
import 'package:trustmedis_careezy/common/widgets/forms/widgets/input_space.dart';

import 'package:trustmedis_careezy/styles/m_colors.dart';

import '../../utils/form_helpers.dart';

enum InputTextAreaRules { email, required }

class InputTextArea extends StatefulWidget {
  const InputTextArea({
    super.key,
    required this.controller,
    required this.label,
    this.descText,
    this.captText,
    this.disabled = false,
    this.isSmall = false,
    this.hideLabel = false,
    this.placeholder,
    this.onSubmitted,
    this.onChanged,
    this.withoutEnterSpace = false,
    this.obscureText = false,
    this.prefixIcon,
    this.suffixIcon,
    this.formHelpers,
    required this.name,
    this.min,
    this.max,
    this.maxDecimal,
    this.rules = const [],
    this.validateCustom = const {},
    this.heightInput,
    this.isAutoFocus = false,
  });

  final TextEditingController controller;
  final String label;
  final String? descText;
  final String? captText;
  final String? placeholder;

  final Map<String, bool Function(String)> validateCustom;
  final bool disabled;
  final bool isAutoFocus;
  final bool isSmall;
  final bool hideLabel;
  final bool obscureText;
  final bool withoutEnterSpace;
  final Widget? prefixIcon;
  final Widget? suffixIcon;
  final FormHelpers? formHelpers;

  final List<InputTextAreaRules> rules;
  final num? min;
  final num? max;
  final double? heightInput;
  final int? maxDecimal;

  final String name;

  final void Function(String)? onSubmitted;
  final void Function(String)? onChanged;

  @override
  State<InputTextArea> createState() => _InputTextAreaState();
}

class _InputTextAreaState extends State<InputTextArea> {
  List<String> messages = [];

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

    initValidate();

    super.initState();

    if (widget.isAutoFocus) focusNode.requestFocus();
  }

  @override
  void dispose() {
    focusNode.dispose();

    super.dispose();
  }

  void initValidate() {
    Map<ValidateRuleType, dynamic> rules = {};

    if (widget.rules.contains(InputTextAreaRules.required)) {
      rules = {ValidateRuleType.required: true};
    }

    if (widget.rules.contains(InputTextAreaRules.email)) {
      rules = {
        ...rules,
        ValidateRuleType.isEmail: true,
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
        type: ValidateType.text,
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
        icon: Icon(
          showPassword ? Icons.remove_red_eye : Icons.remove_red_eye_outlined,
          color: MColors.grey.l4,
        ),
      );
    }

    if (!widget.rules.contains(InputTextAreaRules.required) &&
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

  @override
  Widget build(BuildContext context) {
    final String childrenKey = widget.name;
    final helpers = widget.formHelpers;

    Widget input() => TextField(
          maxLines: 8,
          textInputAction: TextInputAction.newline,
          focusNode: focusNode,
          enabled: !widget.disabled,
          onChanged: onChanged,
          controller: widget.controller,
          style: TextStyle(fontSize: widget.isSmall ? 14 : 16),
          decoration: (InputDecoration(
            prefixIcon: widget.prefixIcon != null
                ? Padding(
                    padding: const EdgeInsets.all(6.0),
                    child: widget.prefixIcon,
                  )
                : null,
            suffixIcon: getSuffixIcon(),
            contentPadding:
                const EdgeInsets.symmetric(horizontal: 16, vertical: 5),
            filled: true,
            hintText: widget.placeholder,
            border: OutlineInputBorder(
              borderRadius: const BorderRadius.all(
                Radius.circular(4),
              ),
              borderSide: BorderSide(
                  color: widget.disabled ? MColors.grey.l4 : MColors.grey.l6,
                  width: 1),
            ),
            helperStyle: TextStyle(color: MColors.grey.l6),
            hintStyle: TextStyle(color: MColors.grey.l6),
            // labelStyle: TextStyle(color: Colors.amber),
            fillColor: widget.disabled ? MColors.grey.l0 : Colors.transparent,
            enabledBorder: OutlineInputBorder(
              borderRadius: const BorderRadius.all(Radius.circular(4)),
              borderSide: BorderSide(
                width: helpers != null &&
                        helpers.getValidateMessage(childrenKey).isNotEmpty
                    ? 2
                    : 1.5,
                color: helpers != null &&
                        helpers.getValidateMessage(childrenKey).isNotEmpty
                    ? MColors.red.l4
                    : MColors.grey.l4,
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
            InputTextAreaRules.required,
          ),
          hideLabel: widget.hideLabel,
        ),

        // DESCCRIPTION TEXT
        InputDesc(text: widget.descText),

        // CANVAS
        InputCanvas(
          isTextArea: true,
          isSmall: widget.isSmall,
          height: widget.heightInput,
          child: helpers == null ? input() : inputWithObx,
        ),

        // CAPTION TEXT
        InputCapt(text: widget.captText),
        InputMessage(helpers: helpers, childrenKey: childrenKey),
        InputSpace(withoutEnterSpace: widget.withoutEnterSpace)
      ],
    );
  }
}
