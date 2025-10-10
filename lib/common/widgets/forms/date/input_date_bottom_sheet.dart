import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:trustmedis_careezy/common/widgets/buttons/button_primary.dart';
import 'package:trustmedis_careezy/common/widgets/layouts/bottom_sheet_canvas.dart';
import 'package:trustmedis_careezy/common/widgets/spacing/m_spacing.dart';
import 'package:trustmedis_careezy/common/widgets/spacing/models/m_spacing_model.dart';

class InputDateBottomSheet extends StatefulWidget {
  const InputDateBottomSheet({
    super.key,
    this.initValue,
    this.minDate,
    this.maxDate,
    required this.onSubmit,
  });

  final DateTime? initValue;
  final DateTime? minDate;
  final DateTime? maxDate;
  final void Function(DateTime value) onSubmit;

  @override
  State<InputDateBottomSheet> createState() => _InputDateBottomSheetState();
}

class _InputDateBottomSheetState extends State<InputDateBottomSheet> {
  DateTime? date;

  @override
  void initState() {
    super.initState();
    setState(() {
      date = widget.initValue ??
          ((widget.minDate != null && DateTime.now().isBefore(widget.minDate!))
              ? widget.minDate
              : DateTime(
                  DateTime.now().year,
                  DateTime.now().month,
                  DateTime.now().day,
                  0,
                  0,
                  0,
                ));
    });
  }

  bool isDateDisabled(DateTime date) {
    if (widget.minDate != null && date.isBefore(widget.minDate!)) {
      return true;
    }
    if (widget.maxDate != null && date.isAfter(widget.maxDate!)) {
      return true;
    }
    return false;
  }

  @override
  Widget build(BuildContext context) {
    return ButtomSheetCavas(
      title: 'Pilih Tanggal',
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
              initialDateTime: date,
              maximumDate: widget.maxDate,
              minimumDate: widget.minDate,
              mode: CupertinoDatePickerMode.date,
              onDateTimeChanged: (DateTime newDate) {
                if (isDateDisabled(newDate)) return;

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
                widget.onSubmit(date ?? DateTime.now());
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
