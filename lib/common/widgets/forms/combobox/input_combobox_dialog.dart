import 'dart:async';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:trustmedis_careezy/common/utils/form_helpers.dart';
import 'package:trustmedis_careezy/common/widgets/buttons/button_primary.dart';
import 'package:trustmedis_careezy/common/widgets/forms/combobox/controllers/combobox_controller.dart';
import 'package:trustmedis_careezy/common/widgets/forms/combobox/models/combobox_model.dart';
import 'package:trustmedis_careezy/common/widgets/forms/combobox/widgets/combobox_header.dart';
import 'package:trustmedis_careezy/common/widgets/forms/combobox/widgets/combobox_input_filter.dart';
import 'package:trustmedis_careezy/common/widgets/forms/combobox/widgets/combobox_opt.dart';
import 'package:trustmedis_careezy/common/widgets/spacing/m_spacing.dart';
import 'package:trustmedis_careezy/common/widgets/spacing/models/m_spacing_model.dart';
import 'package:trustmedis_careezy/common/widgets/typography/m_text.dart';
import 'package:trustmedis_careezy/common/widgets/typography/models/m_text_model.dart';
import 'package:trustmedis_careezy/common/widgets/typography/models/typography_model.dart';
import 'package:skeletonizer/skeletonizer.dart';

class InputComboBoxDialog extends StatefulWidget {
  const InputComboBoxDialog({
    super.key,
    required this.name,
    this.label = 'Data',
    this.isMulti = false,
    this.hideSearchInput = false,
    this.placeholder,
    this.values,
    this.data = const [],
    this.onFilter,
    this.formHelpers,
    this.onChanges,
  });

  final String name;
  final String label;
  final bool isMulti;
  final bool hideSearchInput;
  final String? placeholder;
  final RxList<ComboBoxModel>? values;
  final List<ComboBoxModel> data;
  final Future<List<ComboBoxModel>> Function(
      String searchValue, List<ComboBoxModel>)? onFilter;
  final FormHelpers? formHelpers;
  final void Function(List<ComboBoxModel> data)? onChanges;

  @override
  State<InputComboBoxDialog> createState() => _InputComboBoxDialogState();
}

class _InputComboBoxDialogState extends State<InputComboBoxDialog> {
  final controller = Get.put(ComboBoxController());
  final int rowLoading = 5;

  Timer? bounce;

  @override
  void initState() {
    initValue();
    onBeforeFilter();
    super.initState();
  }

  void initValue() {
    controller.valuesTemp.value = widget.values ?? [];
  }

  void onChoose(ComboBoxModel chooseVal) {
    if (widget.values == null || controller.isLoading.value) return;

    if (!widget.isMulti) {
      controller.valuesTemp.value = widget.values!.value = [chooseVal];
      if (widget.onChanges != null) widget.onChanges!([chooseVal]);
      addValidate();
      Get.back();
    } else {
      if (controller.valuesTemp.map((e) => e.value).contains(chooseVal.value)) {
        controller.valuesTemp.removeWhere((e) => e.value == chooseVal.value);
      } else {
        controller.valuesTemp.add(chooseVal);
      }
    }
  }

  void onChooseMultiData() {
    if (widget.values == null) return;
    widget.values!.value = [...controller.valuesTemp];
    if (widget.onChanges != null) widget.onChanges!([...controller.valuesTemp]);

    addValidate();

    Get.back();
  }

  void addValidate() {
    final helpers = widget.formHelpers;
    final childKey = widget.name;

    // exc validate not init
    if (helpers == null) return;

    widget.formHelpers!.checkValidateMessage(childKey);
  }

  void onBeforeFilter() {
    // cancel when exist
    if (bounce != null) {
      bounce!.cancel();
    }

    bounce = Timer(const Duration(milliseconds: 250), () async {
      if (!controller.isLoading.value) controller.isLoading.value = true;

      controller.data.value = widget.onFilter != null
          ? await widget.onFilter!(
              controller.formHelpers
                  .getTextController(ComboBoxController.kSearch)
                  .text,
              widget.data)
          : widget.data
              .where((element) => element.label.toLowerCase().contains(
                  controller.formHelpers
                      .getTextController(ComboBoxController.kSearch)
                      .text
                      .toLowerCase()))
              .toList();

      if (controller.isLoading.value) controller.isLoading.value = false;
    });
  }

  void goBack() {
    Get.back();
  }

  double getWidthDialog() {
    final width = Get.width;

    if (width < 320) return width;
    if (width < 360) return width - 16;
    return 360.0;
  }

  double getHeightDialog() {
    final double calc = 200 +
        (controller.isLoading.value
            ? 60 * rowLoading
            : (controller.data.length < 7
                ? 50 * controller.data.length
                : 400)) +
        (widget.isMulti ? 30 : 0) -
        (widget.hideSearchInput ? 100 : 0);

    final double heighBondaries = Get.height / 1.7;

    return calc > heighBondaries ? heighBondaries : calc;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: SafeArea(
        bottom: Platform.isAndroid,
        child: Stack(
          children: [
            GestureDetector(
              onTap: goBack,
              child: Container(
                width: Get.width,
                height: Get.height,
                decoration: BoxDecoration(
                  color: Colors.grey.withAlpha((0.1 * 255).toInt()),
                ),
              ),
            ),
            Center(
              child: Obx(
                () => Container(
                  height: getHeightDialog(),
                  width: getWidthDialog(),
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.all(Radius.circular(4)),
                  ),
                  child: Column(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            ComboBoxHeader(
                              goBack: goBack,
                              label: widget.label,
                            ),
                            ComboBoxInputFilter(
                              hideSearchInput: widget.hideSearchInput,
                              formHelpers: controller.formHelpers,
                              onChanged: (_) => onBeforeFilter(),
                            ),
                            Expanded(
                              child: MSpacing(
                                level: SpacingLevel.l2,
                                child: Skeletonizer(
                                  enabled: controller.isLoading.value,
                                  child: !controller.isLoading.value &&
                                          controller.data.isEmpty
                                      ? Center(
                                          child: MText(
                                            text: 'Tidak ada pilihan',
                                            level: MTextLevel.sm,
                                            color: typographyMiddleColor,
                                          ),
                                        )
                                      : ListView.builder(
                                          padding: EdgeInsets.zero,
                                          scrollDirection: Axis.vertical,
                                          shrinkWrap: true,
                                          itemCount: controller.isLoading.value
                                              ? rowLoading
                                              : controller.data.length,
                                          itemBuilder: (BuildContext context,
                                              int index) {
                                            return Obx(
                                              () => ComboBoxOpt(
                                                  useCheckIcon: widget.isMulti,
                                                  onPressed: () => onChoose(
                                                      controller.data[index]),
                                                  isActive: controller
                                                          .isLoading.value
                                                      ? false
                                                      : controller.valuesTemp
                                                          .map((e) => e.value)
                                                          .contains(controller
                                                              .data[index]
                                                              .value),
                                                  text: controller
                                                          .isLoading.value
                                                      ? 'Central African Republic'
                                                      : controller
                                                          .data[index].label),
                                            );
                                          }),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      widget.isMulti
                          ? ButtonPrimary(
                              textButton: 'Choose',
                              onPressed: onChooseMultiData,
                              width: double.infinity,
                            )
                          : const SizedBox()
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
