import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:trustmedis_careezy/common/widgets/cards/models/card_trans_filter_model.dart';
import 'package:trustmedis_careezy/common/widgets/forms/input_month_year_bottom_sheet.dart';
import 'package:trustmedis_careezy/common/widgets/spacing/m_spacing_gap.dart';
import 'package:trustmedis_careezy/common/widgets/spacing/m_spacing_side.dart';
import 'package:trustmedis_careezy/common/widgets/spacing/models/m_spacing_model.dart';
import 'package:trustmedis_careezy/common/widgets/typography/m_text.dart';
import 'package:trustmedis_careezy/common/widgets/typography/models/m_text_model.dart';
import 'package:trustmedis_careezy/common/widgets/typography/models/typography_model.dart';
import 'package:trustmedis_careezy/styles/m_colors.dart';
import 'package:iconify_design/iconify_design.dart';
import 'package:intl/intl.dart';

class CardTransFilter extends StatefulWidget {
  const CardTransFilter({
    super.key,
    required this.title,
    this.monthYear,
    this.categoryValue,
    this.categoryOpts,
    this.onChanges,
  });

  final String title;
  final DateTime? monthYear;
  final String? categoryValue;
  final List<CardTransFilterCategory>? categoryOpts;
  final void Function(CardTransFilterValue resp)? onChanges;

  @override
  State<CardTransFilter> createState() => _CardTransFilterState();
}

class _CardTransFilterState extends State<CardTransFilter> {
  @override
  void initState() {
    super.initState();

    if (widget.onChanges == null) return;

    Map<String, dynamic> tempData = {};

    if (widget.monthYear == null) tempData['monthYear'] = DateTime.now();
    if (widget.categoryValue == null &&
        widget.categoryOpts != null &&
        widget.categoryOpts!.isNotEmpty) {
      tempData['categoryValue'] = widget.categoryOpts![0].value;
    }

    if (tempData.isNotEmpty) {
      widget.onChanges!(
        CardTransFilterValue.fromJson(tempData),
      );
    }
  }

  void onCategoryChange(String value) {
    if (widget.onChanges == null) return;

    widget.onChanges!(
      CardTransFilterValue(
        category: value,
        monthYear: widget.monthYear,
      ),
    );
  }

  void onShowMonthYearCupertino() {
    if (widget.onChanges == null) return;

    Get.bottomSheet(
      InputMonthYearButtomSheet(
        value: widget.monthYear ?? DateTime.now(),
        onSubmit: (value) {
          if (widget.onChanges == null) return;

          widget.onChanges!(
            CardTransFilterValue(
              category: widget.categoryValue,
              monthYear: value,
            ),
          );
        },
      ),
      isScrollControlled: true,
    );
  }

  void onUpdateMonth({bool? isIncrement}) {
    if (widget.onChanges == null) return;

    final date = widget.monthYear ?? DateTime.now();

    int newYear = date.year;
    int newMonth = date.month + (isIncrement == true ? 1 : -1);

    // Adjust the year and month if the new month exceeds 12 or is less than 1
    while (newMonth > 12) {
      newMonth -= 12;
      newYear++;
    }

    while (newMonth < 1) {
      newMonth += 12;
      newYear--;
    }

    // Get the last day of the new month
    int newDay = 1;

    widget.onChanges!(
      CardTransFilterValue(
        category: widget.categoryValue,
        monthYear: DateTime(newYear, newMonth, newDay),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(spacingList[SpacingLevel.l2]!),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.all(
          Radius.circular(spacingList[SpacingLevel.l2]!),
        ),
      ),
      child: Column(
        children: [
          MText(
            text: widget.title,
            level: MTextLevel.sm,
            color: typographyDefaultColor,
            isBold: true,
          ),

          // GAP
          const MSpacingGap(
            level: SpacingLevel.l2,
          ),

          Container(
            width: double.infinity,
            padding: EdgeInsets.all(spacingList[SpacingLevel.l1]!),
            decoration: BoxDecoration(
              color: MColors.blueIHC.l0,
              borderRadius: BorderRadius.all(
                Radius.circular(spacingList[SpacingLevel.l1]!),
              ),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                InkWell(
                  onTap: () => onUpdateMonth(isIncrement: false),
                  child: IconifyIcon(
                    icon: 'tabler:chevron-left',
                    size: 16,
                    color: MColors.grey.l6,
                  ),
                ),
                InkWell(
                  onTap: onShowMonthYearCupertino,
                  child: MText(
                    text: DateFormat('MMMM yyyy', 'id_ID')
                        .format(widget.monthYear ?? DateTime.now()),
                    level: MTextLevel.xs,
                    color: Colors.black,
                  ),
                ),
                InkWell(
                  onTap: () => onUpdateMonth(isIncrement: true),
                  child: IconifyIcon(
                    icon: 'tabler:chevron-right',
                    size: 16,
                    color: MColors.grey.l6,
                  ),
                ),
              ],
            ),
          ),

          // GAP
          const MSpacingGap(
            level: SpacingLevel.l2,
          ),

          if (widget.categoryOpts != null && widget.categoryOpts!.isNotEmpty)
            SizedBox(
              width: double.infinity,
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    ...widget.categoryOpts!.map((e) {
                      bool isSelected = e.value == widget.categoryValue;

                      return InkWell(
                        onTap: () => onCategoryChange(e.value),
                        child: MSpacingSide(
                          rightLevel: SpacingLevel.l1_5,
                          child: Container(
                            padding: EdgeInsets.symmetric(
                              horizontal: spacingList[SpacingLevel.l1_5]!,
                              vertical: spacingList[SpacingLevel.l0]!,
                            ),
                            decoration: BoxDecoration(
                              color: isSelected ? MColors.greenIHC.l6 : null,
                              borderRadius: BorderRadius.all(
                                Radius.circular(spacingList[SpacingLevel.l0]!),
                              ),
                              border: isSelected
                                  ? null
                                  : Border.all(
                                      width: 1,
                                      color: MColors.grey.l4,
                                    ),
                            ),
                            child: MText(
                              text: e.label,
                              level: MTextLevel.xs,
                              color:
                                  isSelected ? Colors.white : MColors.grey.l8,
                            ),
                          ),
                        ),
                      );
                    }).toList(),
                  ],
                ),
              ),
            )
        ],
      ),
    );
  }
}
