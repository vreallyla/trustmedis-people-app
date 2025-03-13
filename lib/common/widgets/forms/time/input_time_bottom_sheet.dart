import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:trustmedis_careezy/common/widgets/buttons/button_primary.dart';
import 'package:trustmedis_careezy/common/widgets/layouts/bottom_sheet_canvas.dart';
import 'package:trustmedis_careezy/common/widgets/spacing/m_spacing.dart';
import 'package:trustmedis_careezy/common/widgets/spacing/models/m_spacing_model.dart';
import 'package:trustmedis_careezy/common/utils/datetime_helpers.dart';

class InputTimeBottomSheet extends StatefulWidget {
  const InputTimeBottomSheet({
    super.key,
    this.minDate,
    this.maxDate,
    this.initValue,
    required this.onSubmit,
  });

  final TimeOfDay? minDate;
  final TimeOfDay? maxDate;
  final TimeOfDay? initValue;
  final void Function(TimeOfDay value) onSubmit;

  @override
  State<InputTimeBottomSheet> createState() => _InputTimeBottomSheetState();
}

class _InputTimeBottomSheetState extends State<InputTimeBottomSheet> {
  DateTime? date;
  DateTime? setMindate;
  DateTime? setMaxdate;

  @override
  void initState() {
    super.initState();
    setState(() {
      date = widget.initValue != null
          ? convertTimeOfDayToDateTime(widget.initValue!)
          : null;

      setMindate = widget.minDate != null
          ? convertTimeOfDayToDateTime(widget.minDate!)
          : null;

      setMaxdate = widget.maxDate != null
          ? convertTimeOfDayToDateTime(widget.minDate!)
          : null;
    });
  }

  bool isTimeDisabled(DateTime date) {
    final int timeMinutes =
        timeOfDayToMinutes(TimeOfDay(hour: date.hour, minute: date.minute));

    if (setMindate != null &&
        timeMinutes < timeOfDayToMinutes(widget.minDate!)) {
      return true;
    }
    if (setMaxdate != null &&
        timeMinutes > timeOfDayToMinutes(widget.maxDate!)) {
      return true;
    }

    return false;
  }

  @override
  Widget build(BuildContext context) {
    return ButtomSheetCavas(
      title: 'Pilih Waktu',
      withoutPadding: true,
      withoutScroll: true,
      height: 300,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            height: 250,
            width: double.infinity,
            child: CupertinoDatePicker(
              mode: CupertinoDatePickerMode.time,
              use24hFormat: true,
              initialDateTime: date,
              minimumDate: setMindate,
              maximumDate: setMaxdate,
              onDateTimeChanged: (DateTime newDate) {
                if (isTimeDisabled(newDate)) return;

                setState(() {
                  date = newDate;
                });
              },
            ),
          ),
          MSpacing(
            level: SpacingLevel.l2,
            symmetric: MSpacingType.horizontal,
            child: ButtonPrimary(
              width: double.infinity,
              textButton: 'Atur',
              onPressed: () {
                widget.onSubmit(date != null
                    ? TimeOfDay(hour: date!.hour, minute: date!.minute)
                    : TimeOfDay.now());
                Get.back();
              },
              level: ButtonLevel.md,
            ),
          ),
        ],
      ),
    );
  }
}
