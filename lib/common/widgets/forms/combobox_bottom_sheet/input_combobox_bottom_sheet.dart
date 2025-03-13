import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:trustmedis_careezy/common/constants/assets.dart';
import 'package:trustmedis_careezy/common/controllers/loading_controller.dart';
import 'package:trustmedis_careezy/common/utils/form_helpers.dart';
import 'package:trustmedis_careezy/common/widgets/buttons/button_back_or_exc.dart';
import 'package:trustmedis_careezy/common/widgets/cards/card_no_data.dart';
import 'package:trustmedis_careezy/common/widgets/forms/combobox/input_combobox.dart';
import 'package:trustmedis_careezy/common/widgets/forms/combobox/models/combobox_model.dart';
import 'package:trustmedis_careezy/common/widgets/forms/combobox_bottom_sheet/input_combobox_bottom_sheet_controller.dart';
import 'package:trustmedis_careezy/common/widgets/forms/combobox_bottom_sheet/widgets/combobox_bottom_sheet_input.dart';
import 'package:trustmedis_careezy/common/widgets/forms/combobox_bottom_sheet/widgets/combobox_bottom_sheet_loading.dart';
import 'package:trustmedis_careezy/common/widgets/forms/combobox_bottom_sheet/widgets/combobox_bottom_sheet_row.dart';
import 'package:trustmedis_careezy/common/widgets/layouts/bottom_sheet_canvas.dart';
import 'package:trustmedis_careezy/common/widgets/spacing/m_spacing.dart';
import 'package:trustmedis_careezy/common/widgets/spacing/m_spacing_gap.dart';
import 'package:trustmedis_careezy/common/widgets/spacing/models/m_spacing_model.dart';
import 'package:trustmedis_careezy/common/widgets/typography/models/typography_model.dart';
import 'package:trustmedis_careezy/styles/m_colors.dart';

// todo: min & max while use multi mode
// todo: validation
class InputComboBoxBottomSheet extends StatefulWidget {
  const InputComboBoxBottomSheet({
    super.key,
    required this.name,
    required this.label,
    this.labelBack = 'Cancel',
    this.labelExc = 'Choose',
    this.hideSearchInput = false,
    this.isMulti = false,
    this.placeholder = '',
    this.data = const [],
    this.rules = const [],
    this.min,
    this.max,
    this.formHelpers,
    this.onBack,
    this.onExc,
    this.onFilter,
  });

  final String name;
  final String label;
  final String labelBack;
  final String labelExc;
  final bool hideSearchInput;
  final bool isMulti;
  final String placeholder;
  final List<ComboBoxModel> data;
  final List<InputComboBoxRules> rules;
  final int? min;
  final int? max;
  final FormHelpers? formHelpers;
  final void Function()? onBack;
  final Future<void> Function(RxList<ComboBoxModel> vals)? onExc;
  final Future<List<ComboBoxModel>> Function(
      String searchValue, List<ComboBoxModel>)? onFilter;

  @override
  State<InputComboBoxBottomSheet> createState() =>
      _InputComboBoxBottomSheetState();
}

class _InputComboBoxBottomSheetState extends State<InputComboBoxBottomSheet> {
  final c = Get.put(InputComboBoxBottomSheetController());
  final loadingC = Get.find<LoadingController>();

  final String loadingKey = InputComboBoxBottomSheetController.kLoading;
  final String loadingSubmitKey =
      InputComboBoxBottomSheetController.kLoadingSubmit;
  final String dataKey = InputComboBoxBottomSheetController.kData;
  final String searchValKey = InputComboBoxBottomSheetController.kSearch;
  final String tempValKey = InputComboBoxBottomSheetController.kTempVal;

  Timer? bounce;

  @override
  void initState() {
    loadCurrVal();
    onLoad('');
    super.initState();
  }

  Future<void> onLoad(String val) async {
    await Future.delayed(const Duration(milliseconds: 500));

    // show loading
    loadingC.setTrue(loadingKey);

    // filter process
    c.formHelpers.getComboBoxValues(dataKey).value = widget.onFilter != null
        ? await widget.onFilter!(val, widget.data)
        : val.split(' ').join('').isEmpty
            ? widget.data
            : widget.data
                .where((element) => element.label.toLowerCase().contains(c
                    .formHelpers
                    .getTextController(searchValKey)
                    .text
                    .toLowerCase()))
                .toList();

    // hide loading
    loadingC.setFalse(loadingKey);
  }

  void loadCurrVal() {
    if (widget.formHelpers == null) return;

    final currVal = widget.formHelpers!.getComboBoxValues(widget.name);

    c.formHelpers.getComboBoxValues(tempValKey).value = currVal.toList();
  }

  void onRunFilter(String val) {
    // cancel when exist
    if (bounce != null) {
      bounce!.cancel();
    }

    bounce = Timer(const Duration(milliseconds: 100), () async {
      await onLoad(val);
    });
  }

  @override
  void dispose() {
    if (bounce != null) bounce!.cancel();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    double getBottomSheetHeight() {
      return 320;
    }

    double getContentHeight() {
      return getBottomSheetHeight() - 18;
    }

    return ButtomSheetCavas(
        title: widget.label,
        withoutScroll: true,
        height: getBottomSheetHeight(),
        child: SizedBox(
          height: getContentHeight(),
          child: Column(
            children: [
              // START: GAP
              const MSpacingGap(),
              // END: GAP

              // START: SEARCH INPUT
              if (!widget.hideSearchInput)
                ComboBoxBottomSheetInput(
                  placeholder: widget.placeholder,
                  onFilter: onRunFilter,
                ),
              // END: SEARCH INPUT

              Expanded(
                child: Obx(
                  () => !loadingC.getVars(loadingKey) &&
                          c.formHelpers.getComboBoxValues(dataKey).isEmpty
                      ? const CardNoData()
                      : ListView.builder(
                          padding: EdgeInsets.zero,
                          shrinkWrap: true,
                          itemCount: !loadingC.getVars(loadingKey)
                              ? c.formHelpers.getComboBoxValues(dataKey).length
                              : 4,
                          itemBuilder: (BuildContext context, int index) {
                            return Obx(() => !loadingC.getVars(loadingKey)
                                ? ComboBoxBottomSheetRow(
                                    data: c.formHelpers
                                        .getComboBoxValues(dataKey)[index],
                                  )
                                : const ComboBoxBottomSheetLoading());
                          },
                        ),
                ),
              ),

              // START: FOOTER BUTTON
              Obx(
                () => ButtonBackOrExc(
                  bgColor: Colors.white,
                  hasTopPadding: true,
                  labelBack: widget.labelBack,
                  labelExc: widget.labelExc,
                  onBack: Get.back,
                  onExc: () async {
                    if (widget.onExc != null) {
                      await widget
                          .onExc!(c.formHelpers.getComboBoxValues(tempValKey));
                    }
                  },
                  disabledExc: loadingC.getVars(loadingKey) ||
                      loadingC.getVars(loadingSubmitKey),
                  disabledBack: loadingC.getVars(loadingKey) ||
                      loadingC.getVars(loadingSubmitKey),
                ),
              ),
              // END: FOOTER BUTTON
            ],
          ),
        ));
  }

  Obx checkBoxSwitch() {
    return Obx(
      () {
        final isChecked = c.formHelpers
            .getComboBoxValues(InputComboBoxBottomSheetController.kTempVal)
            .any((element) => element.value == "1");

        return Container(
          height: 20,
          width: 20,
          decoration: BoxDecoration(
            color: isChecked ? MColors.blueIHC.l6 : Colors.white,
            border: Border.all(
                color: typographyLightColor, width: !isChecked ? 1 : 0),
            borderRadius: const BorderRadius.all(
              Radius.circular(4),
            ),
          ),
          child: MSpacing(
            level: SpacingLevel.l0,
            child: SvgPicture.asset(
              Assets.iconCheckWhiteMini,
            ),
          ),
        );
      },
    );
  }
}
