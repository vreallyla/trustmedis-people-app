import 'package:flutter/material.dart';

class InputCheckbox extends StatefulWidget {
  const InputCheckbox({super.key});

  @override
  State<InputCheckbox> createState() => _InputCheckboxState();
}

class _InputCheckboxState extends State<InputCheckbox> {
  bool isChecked = false;

  @override
  Widget build(BuildContext context) {
    Color getColor(Set<WidgetState> states) {
      const Set<WidgetState> interactiveStates = <WidgetState>{
        WidgetState.pressed,
        WidgetState.hovered,
        WidgetState.focused,
      };
      if (states.any(interactiveStates.contains)) {
        return Colors.blue;
      }
      return Colors.white30;
    }

    return Row(
      children: [
        Checkbox(
          checkColor: Colors.white,
          fillColor: WidgetStateProperty.resolveWith(getColor),
          value: isChecked,
          onChanged: (bool? value) {
            setState(() {
              isChecked = value!;
            });
          },
        ),
        const Text(
          'I agree with Term & Condition',
          style: TextStyle(color: Colors.white),
        )
      ],
    );
  }
}
