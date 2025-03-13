import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:trustmedis_careezy/common/widgets/buttons/button_primary.dart';
import 'package:trustmedis_careezy/common/widgets/layouts/bottom_sheet_canvas.dart';
import 'package:trustmedis_careezy/common/widgets/spacing/m_spacing_gap.dart';
import 'package:trustmedis_careezy/common/widgets/spacing/models/m_spacing_model.dart';

class InputMonthYearButtomSheet extends StatefulWidget {
  const InputMonthYearButtomSheet({
    super.key,
    this.title,
    this.value,
    this.onSubmit,
  });

  final String? title;
  final DateTime? value;
  final void Function(DateTime value)? onSubmit;

  @override
  State<InputMonthYearButtomSheet> createState() =>
      _InputMonthYearButtomSheetState();
}

class _InputMonthYearButtomSheetState extends State<InputMonthYearButtomSheet> {
  final double height = 250;

  late DateTime _selectedDate;
  late int _selectedMonth;
  late int _selectedYear;

  final List<String> _months = [
    'Januari',
    'Februari',
    'Maret',
    'April',
    'Mei',
    'Juni',
    'Juli',
    'Agustus',
    'September',
    'Oktober',
    'November',
    'Desember'
  ];

  final int rangeYear = DateTime.now().year - 1970;
  final int startYear = 1980;

  late List<int> _years = [];

  @override
  void initState() {
    super.initState();
    _selectedDate = widget.value ?? DateTime.now();
    _selectedMonth = _selectedDate.month - 1;

    _years = List<int>.generate(rangeYear, (int index) => startYear + index);
    _selectedYear = _selectedDate.year;
  }

  void onSet() {
    if (widget.onSubmit == null) return;

    widget.onSubmit!(DateTime(_selectedYear, _selectedMonth + 1, 1));
    Get.back();
  }

  @override
  Widget build(BuildContext context) {
    return ButtomSheetCavas(
        title: widget.title ?? 'Pilih Bulan dan Tahun',
        height: height,
        child: SizedBox(
          width: double.infinity,
          height: height,
          child: Column(
            children: [
              Expanded(
                child: Row(
                  children: [
                    Expanded(
                      child: CupertinoPicker.builder(
                        itemExtent: 32.0,
                        onSelectedItemChanged: (int index) {
                          setState(() {
                            _selectedMonth = index % 12;
                          });
                        },
                        childCount: null, // null makes it infinite
                        itemBuilder: (context, index) {
                          final monthIndex = index % 12;
                          return Center(child: Text(_months[monthIndex]));
                        },
                        scrollController: FixedExtentScrollController(
                          initialItem:
                              _selectedMonth + 12 * 1000, // Start in the middle
                        ),
                      ),
                    ),
                    Expanded(
                      child: CupertinoPicker(
                        itemExtent: 32.0,
                        onSelectedItemChanged: (int index) {
                          setState(() {
                            _selectedYear = _years[index];
                          });
                        },
                        scrollController: FixedExtentScrollController(
                            initialItem: _years.indexOf(_selectedYear)),
                        children: _years.map((int year) {
                          return Text(
                            year.toString(),
                          );
                        }).toList(),
                      ),
                    ),
                  ],
                ),
              ),

              // START: BUTTON SET
              ButtonPrimary(
                width: double.infinity,
                level: ButtonLevel.md,
                textButton: 'Atur',
                onPressed: onSet,
              ),

              const MSpacingGap(
                level: SpacingLevel.l2,
              ),

              // END: BUTTON SET
            ],
          ),
        ));
  }
}
