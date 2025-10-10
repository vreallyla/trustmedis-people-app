import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:iconify_design/iconify_design.dart';
import 'package:trustmedis_careezy/common/constants/assets.dart';
import 'package:trustmedis_careezy/common/constants/keys.dart';
import 'package:trustmedis_careezy/common/constants/loading_keys.dart';
import 'package:trustmedis_careezy/common/controllers/auth_global_controller.dart';
import 'package:trustmedis_careezy/common/controllers/dialog_message_controller.dart';
import 'package:trustmedis_careezy/common/controllers/loading_controller.dart';
import 'package:trustmedis_careezy/common/queries/auth_query.dart';
import 'package:trustmedis_careezy/common/queries/masters/m_schedule_query.dart';
import 'package:trustmedis_careezy/common/queries/transactions/requests/r_shift_switch_query.dart';
import 'package:trustmedis_careezy/common/utils/datetime_helpers.dart';

import 'package:trustmedis_careezy/common/utils/form_helpers.dart';
import 'package:trustmedis_careezy/common/utils/graphql_helpers.dart';
import 'package:trustmedis_careezy/common/utils/keyboard_helpers.dart';
import 'package:trustmedis_careezy/common/utils/log.dart';
import 'package:trustmedis_careezy/common/widgets/bottom_sheets/bottom_sheet_opts.dart';
import 'package:trustmedis_careezy/common/widgets/forms/combobox/models/combobox_model.dart';
import 'package:trustmedis_careezy/common/widgets/image_network.dart';
import 'package:trustmedis_careezy/common/widgets/spacing/m_spacing_gap.dart';
import 'package:trustmedis_careezy/common/widgets/spacing/models/m_spacing_model.dart';
import 'package:trustmedis_careezy/common/widgets/typography/m_text.dart';
import 'package:trustmedis_careezy/common/widgets/typography/models/m_text_model.dart';
import 'package:trustmedis_careezy/common/widgets/typography/models/typography_model.dart';
import 'package:trustmedis_careezy/features/data_list_with_date_n_category_filter/data_list_with_date_n_category_filter_vars.dart';
import 'package:trustmedis_careezy/modules/main/screens/tabs/request/shift_switch/data/shift_switch_data_controller.dart';
import 'package:trustmedis_careezy/modules/main/screens/tabs/request/shift_switch/req_details/shift_switch_req_detail_controller.dart';
import 'package:trustmedis_careezy/modules/main/screens/tabs/request/shift_switch/shift_switch_vars.dart';
import 'package:trustmedis_careezy/common/models/dialog_message_model.dart';
import 'package:trustmedis_careezy/styles/m_colors.dart';
import 'package:skeletonizer/skeletonizer.dart';

class ShiftSwitchEditController extends GetxController {
  final authC = Get.find<AuthCredentialController>();
  final String? id = Get.parameters['id'];

  final dataC = Get.find<ShiftSwitchDataController>();
  final detailC = Get.find<ShiftSwitchReqDetailController>();
  final dialogC = Get.find<DialogMessageConttroler>();
  final loadingC = Get.find<LoadingController>();

  final divisionId = Rxn<int>();
  final branchId = Rxn<int>();

  final gql = GraphQLHelper();

  final formHelpers = FormHelpers(formData: {
    ShiftSwitchVars.employeeCode: TextEditingController().obs,
    ShiftSwitchVars.employeeName: TextEditingController().obs,
    ShiftSwitchVars.divisionName: TextEditingController().obs,
    ShiftSwitchVars.subDivisionName: TextEditingController().obs,
    ShiftSwitchVars.alasanTukar: TextEditingController().obs,
    ShiftSwitchVars.pegawaiId: <ComboBoxModel>[].obs,
    ShiftSwitchVars.pegawaiIdKepada: <ComboBoxModel>[].obs,
    ShiftSwitchVars.shiftIdAkhir: <ComboBoxModel>[].obs,
    ShiftSwitchVars.shiftIdAwal: <ComboBoxModel>[].obs,
    ShiftSwitchVars.tanggalTukar: (null as DateTime?).obs,
  });

  final isLoadDataPending = true.obs;
  final isSubmitData = false.obs;

  late Worker _dateReqWorker;
  late Worker _everDetailChanges;

  @override
  void onInit() {
    super.onInit();

    _dateReqWorker =
        ever(formHelpers.getDateValues(ShiftSwitchVars.tanggalTukar), (date) {
      onLoadShiftReq(date);
    });

    _everDetailChanges = ever(detailC.details, (details) async {
      if (details.isEmpty) return;

      final kAlasanTukar = ShiftSwitchVars.alasanTukar;
      final kPegawaiId = ShiftSwitchVars.pegawaiId;
      final kPegawaiIdKepada = ShiftSwitchVars.pegawaiIdKepada;
      final kShiftIdAkhir = ShiftSwitchVars.shiftIdAkhir;
      final kShiftIdAwal = ShiftSwitchVars.shiftIdAwal;
      final kTanggalTukar = ShiftSwitchVars.tanggalTukar;

      formHelpers.getTextController(kAlasanTukar).text =
          details[kAlasanTukar] ?? '';

      formHelpers.getComboBoxValues(kShiftIdAkhir).value = [
        ComboBoxModel(
            value: details['shiftAkhir']['id'].toString(),
            label: details['shiftAkhir']['nama'])
      ];
      formHelpers.getComboBoxValues(kShiftIdAwal).value = [
        ComboBoxModel(
            value: details['shiftAwal']['id'].toString(),
            label: details['shiftAwal']['nama'])
      ];

      formHelpers.getComboBoxValues(kPegawaiId).value = [
        ComboBoxModel(
            value: details['pegawaiPemohon']['id'].toString(),
            label: details['pegawaiPemohon']['pegawaiNama'])
      ];
      formHelpers.getComboBoxValues(kPegawaiIdKepada).value = [
        ComboBoxModel(
            value: details['pegawaiPenerima']['id'].toString(),
            label: details['pegawaiPenerima']['pegawaiNama'])
      ];

      await Future.delayed(const Duration(milliseconds: 250));
      formHelpers.getDateValues(kTanggalTukar).value =
          DateTime.tryParse(details[kTanggalTukar]);
    });
  }

  @override
  void onReady() {
    userInfo();
    setValidate();
    detailC.getDetails(withLoading: true);

    super.onReady();
  }

  @override
  void onClose() {
    formHelpers.reset();
    _dateReqWorker.dispose();
    _everDetailChanges.dispose();

    super.onClose();
  }

  void onLoadShiftReq(DateTime? date) async {
    final kPegawaiIdKepada = ShiftSwitchVars.pegawaiIdKepada;
    final kShiftIdAkhir = ShiftSwitchVars.shiftIdAkhir;
    final kShiftIdAwal = ShiftSwitchVars.shiftIdAwal;
    if (date == null) {
      formHelpers.getComboBoxValues(kPegawaiIdKepada).value = [];
      formHelpers.getComboBoxValues(kShiftIdAkhir).value = [];
      formHelpers.getComboBoxValues(kShiftIdAwal).value = [];
      return;
    }

    try {
      await Future.delayed(const Duration(milliseconds: 250));
      loadingC.setTrue(LoadingKeys.global);
      // START: FROM SHIFT
      final fetchFromShift = await gql.run(
        MScheduleQuery.reqOne,
        isMutate: false,
        showQuery: true,
        variables: {
          'filter': {
            'date': {'eq': dateParseToYmd(date)},
            'isActive': {'is': true},
            'employeeId': {'eq': authC.vars.value.employeeId}
          },
        },
      );

      final fromShiftData = (fetchFromShift?['nodes']) is List &&
              (fetchFromShift?['nodes']).isNotEmpty
          ? (fetchFromShift!['nodes'])[0]
          : {};

      formHelpers.getComboBoxValues(kShiftIdAwal).value =
          (fromShiftData?['shiftId']) != null
              ? [
                  ComboBoxModel(
                      value: fromShiftData['shift']['id'],
                      label: fromShiftData['shift']['nama'])
                ]
              : [];
      // END: FROM SHIFT

      // START: TO SHIFT
      if (formHelpers.getComboBoxValues(kPegawaiIdKepada).isNotEmpty) {
        final fetchToShift = await gql.run(
          MScheduleQuery.reqOne,
          isMutate: false,
          showQuery: true,
          variables: {
            'filter': {
              'date': {'eq': dateParseToYmd(date)},
              'isActive': {'is': true},
              'employeeId': {
                'eq': int.parse(
                    formHelpers.getComboBoxValues(kPegawaiIdKepada)[0].value)
              }
            },
          },
        );

        final toShiftData = (fetchToShift?['nodes']) is List &&
                (fetchToShift?['nodes']).isNotEmpty
            ? (fetchToShift!['nodes'])[0]
            : {};
        Logger().info([
          (toShiftData?['shiftId']) != null,
          (toShiftData?['shiftId']),
          (fromShiftData?['shiftId'])
        ], title: 'to shift data');

        if ((toShiftData?['shiftId']) != null &&
            (toShiftData?['shiftId']) != (fromShiftData?['shiftId'])) {
          formHelpers.getComboBoxValues(kShiftIdAkhir).value = [
            ComboBoxModel(
                value: toShiftData['shift']['id'],
                label: toShiftData['shift']['nama'])
          ];
        } else {
          formHelpers.getComboBoxValues(kPegawaiIdKepada).value = [];
          formHelpers.getComboBoxValues(kShiftIdAkhir).value = [];
        }
      }
      // END: TO SHIFT
    } catch (e) {
      if (GetKeys.checkError(e)) return;

      formHelpers.getComboBoxValues(kPegawaiIdKepada).value = [];
      formHelpers.getComboBoxValues(kShiftIdAkhir).value = [];
      formHelpers.getComboBoxValues(kShiftIdAwal).value = [];
    } finally {
      loadingC.setFalse(LoadingKeys.global);
    }
  }

  void setValidate() {
    final kPegawaiId = ShiftSwitchVars.pegawaiId;
    final kPegawaiIdKepada = ShiftSwitchVars.pegawaiIdKepada;

    formHelpers.initValidate(ValidateRules(
      name: kPegawaiId,
      label: ShiftSwitchLabel.pegawaiId,
      type: ValidateType.combobox,
      rules: {ValidateRuleType.required: true},
    ));

    formHelpers.initValidate(ValidateRules(
      name: kPegawaiIdKepada,
      label: ShiftSwitchLabel.pegawaiIdKepada,
      type: ValidateType.combobox,
      rules: {ValidateRuleType.required: true},
    ));
  }

  void userInfo() async {
    isLoadDataPending.value = true;
    try {
      final fetch = await gql.run(
        AuthQuery.check,
      );
      if (fetch is! Map || fetch == null || fetch.keys.isEmpty) return;

      if (fetch['__typename'] != 'User') return;

      if (fetch['pegawai']?['divisi']?['id'] != null) {
        divisionId.value =
            int.parse(fetch['pegawai']!['divisi']!['id'].toString());
      }
      if (fetch['pegawai']?['cabang']?['id'] != null) {
        branchId.value =
            int.parse(fetch['pegawai']!['cabang']!['id'].toString());
      }

      formHelpers.getTextController(ShiftSwitchVars.employeeCode).text =
          fetch['pegawai']['pegawaiNomor'];
      formHelpers.getTextController(ShiftSwitchVars.employeeName).text =
          fetch['pegawai']['pegawaiNama'];
      formHelpers.getTextController(ShiftSwitchVars.divisionName).text =
          fetch['pegawai']?['divisi']?['name'] ?? '-';
      formHelpers.getTextController(ShiftSwitchVars.subDivisionName).text =
          fetch['pegawai']?['subDivisi']?['name'] ?? '-';

      formHelpers.getComboBoxValues(ShiftSwitchVars.pegawaiId).value = [
        ComboBoxModel(
            value: (fetch['pegawai']['id']).toString(),
            label: fetch['pegawai']['pegawaiNama'])
      ];
    } catch (err) {
      if (GetKeys.checkError(err)) return;
    } finally {
      isLoadDataPending.value = false;
    }
  }

  void onSubmit() async {
    if (!formHelpers.isValidateValid()) {
      return;
    }

    final kAlasanTukar = ShiftSwitchVars.alasanTukar;
    final kPegawaiId = ShiftSwitchVars.pegawaiId;
    final kPegawaiIdKepada = ShiftSwitchVars.pegawaiIdKepada;
    final kShiftIdAkhir = ShiftSwitchVars.shiftIdAkhir;
    final kShiftIdAwal = ShiftSwitchVars.shiftIdAwal;
    final kTanggalTukar = ShiftSwitchVars.tanggalTukar;

    final Map<String, dynamic> values = formHelpers.getValues();

    final Map<String, dynamic> vars = {
      "input": {
        "id": int.parse(id!),
        "update": {
          kPegawaiId: int.parse(values[kPegawaiId]),
          kPegawaiIdKepada: int.parse(values[kPegawaiIdKepada]),
          kShiftIdAkhir: int.parse(values[kShiftIdAkhir]),
          kShiftIdAwal: int.parse(values[kShiftIdAwal]),
          kAlasanTukar: values[kAlasanTukar],
          kTanggalTukar: values[kTanggalTukar],
        }
      }
    };

    try {
      closeKeyboard();
      isSubmitData.value = true;
      await Future.delayed(const Duration(milliseconds: 250));
      // // fetch create switch shift
      final fetch = await gql.run(
        RShiftSwitchQuery.update,
        isMutate: true,
        variables: vars,
        showError: false,
      );

      if (fetch is! Map || fetch == null || fetch.keys.isEmpty) return;

      dataC.groupMonthYear.value = (formHelpers.formData[kTanggalTukar]).value;
      dataC.listCategory.value =
          DataListWithDateAndCategoryFilterVars.statusRowPending;

      await Future.delayed(const Duration(milliseconds: 150));
      dataC.listCategory.value =
          DataListWithDateAndCategoryFilterVars.statusRowAll;

      await Future.delayed(const Duration(milliseconds: 250));

      Get.back();

      await Future.delayed(const Duration(milliseconds: 250));

      dialogC.add(const DialogMessageModel(
        title: 'Tukar Shift Berhasil',
        message: 'Tukar shift Anda berhasil. Anda dapat melihat status.',
        typeMsg: DialogMessageType.success,
      ));
    } catch (err) {
      if (GetKeys.checkError(err)) return;

      String defaultMsg = 'Tukar shift Anda gagal. Silakan coba lagi.';

      dialogC.add(DialogMessageModel(
        message: err is Map ? err['message'] ?? defaultMsg : defaultMsg,
        title: 'Tukar Shift Gagal',
        typeMsg: DialogMessageType.error,
        iconSvgPath: Assets.dialogRemove,
      ));
    } finally {
      isSubmitData.value = false;
    }
  }

  void onOpenPartisipantBottomSheet() {
    Get.bottomSheet(
      ButtomSheetOpts<Map<String, dynamic>>(
        title: 'Pilih Pegawai',
        placeholder: 'Cari Pegawai / Shift',
        dataDummyLoading: List.generate(
          10,
          (index) => {},
        ),
        onSelected: (row, data, isMultiple, canEmpty) {
          List<Map<String, dynamic>> response = data;
          final alreadyChecked = data.any((e) => e['id'] == row['id']);

          if (isMultiple) {
            response = alreadyChecked
                ? canEmpty && response.length == 1
                    ? response
                        .where((e) => e.toString() != row.toString())
                        .toList()
                    : response
                : [...response, row];
          } else {
            final alreadySelected = response.length == 1;
            response =
                alreadySelected && alreadyChecked && canEmpty ? [] : [row];
          }

          return response;
        },
        onRow: (dt, dataSelected) {
          return Container(
            padding: EdgeInsets.symmetric(vertical: 16),
            decoration: BoxDecoration(
              color: dataSelected.any((e) => e['id'] == dt['id'])
                  ? MColors.greenIHC.l1
                  : null,
              border: Border(
                bottom: BorderSide(
                  width: 1,
                  color: dataSelected.any((e) => e['id'] == dt['id'])
                      ? MColors.greenIHC.l6
                      : MColors.grey.l1,
                ),
              ),
            ),
            child: Row(
              children: [
                if ((dt['employee']?['filePhoto']?['filePhoto']) != null)
                  ImageNetwork(
                    imageUrl: dt['employee']['filePhoto']['filePhoto'],
                    height: spacingList[SpacingLevel.l5]!,
                    width: spacingList[SpacingLevel.l5]!,
                    isRounded: true,
                  )
                else
                  Skeleton.replace(
                    replacement: Bone.circle(
                      size: spacingList[SpacingLevel.l5]!,
                    ),
                    child: Container(
                      height: spacingList[SpacingLevel.l5]!,
                      width: spacingList[SpacingLevel.l5]!,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(100),
                        color: MColors.grey.l4,
                      ),
                      child: IconifyIcon(
                        icon: 'tabler:user',
                        size: spacingList[SpacingLevel.l5]!,
                        color: MColors.grey.l1,
                      ),
                    ),
                  ),
                MSpacingGap(
                  level: SpacingLevel.l2,
                  symmetric: MSpacingType.horizontal,
                ),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      MText(
                        text: dt['employee']?['pegawaiNama'] ??
                            'nama pegawai kosong',
                        level: MTextLevel.sm,
                        color: typographyDefaultColor,
                        isBold: true,
                      ),
                      MSpacingGap(
                        level: SpacingLevel.l0,
                      ),
                      MText(
                        text: dt['shift']?['nama'] ?? 'shift kosong',
                        level: MTextLevel.xs,
                        color: MColors.grey.l6,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
        onFilter: (String q, int page) async {
          final date =
              formHelpers.getDateValues(ShiftSwitchVars.tanggalTukar).value;
          final shiftFrom = formHelpers
                  .getComboBoxValues(ShiftSwitchVars.shiftIdAwal)
                  .isEmpty
              ? null
              : formHelpers.getComboBoxValues(ShiftSwitchVars.shiftIdAwal)[0];
          final fetch = await gql.run(
            MScheduleQuery.reqList,
            isMutate: false,
            showQuery: true,
            variables: {
              'paging': {
                'limit': 50,
                'offset': (page - 1) * 50,
              },
              'filter': {
                'isActive': {'is': true},
                ...(date != null
                    ? {
                        'date': {
                          'eq': dateParseToYmd(
                            formHelpers
                                .getDateValues(ShiftSwitchVars.tanggalTukar)
                                .value,
                          )
                        }
                      }
                    : {}),
                // // filter by shift from
                'and': [
                  {
                    'shiftId': {'gt': 0}
                  },
                  ...(shiftFrom != null
                      ? [
                          {
                            'shiftId': {
                              'neq': int.parse(shiftFrom.value),
                            }
                          }
                        ]
                      : []),
                ],
                // // filter by search query
                ...(q.isNotEmpty
                    ? {
                        'or': [
                          {
                            'employee': {
                              'pegawaiNama': {'iLike': '%$q%'}
                            }
                          },
                          {
                            'shift': {
                              'nama': {'iLike': '%$q%'}
                            }
                          },
                        ]
                      }
                    : {}),
                // // filter by division and branch
                'employee': {
                  ...(divisionId.value != null
                      ? {
                          'pegawaiDivisiId': {
                            'eq': divisionId.value,
                          }
                        }
                      : {}),
                  ...(branchId.value != null
                      ? {
                          'pegawaiCabangId': {
                            'eq': branchId.value,
                          }
                        }
                      : {}),
                }
              },
            },
          );

          Logger().info(fetch, title: 'fetch shift switch participants');
          Logger().info(fetch?['nodes'] ?? 'okokok',
              title: 'fetch shift switch participants 2');

          return ((fetch?['nodes']) ?? [])
              .map<Map<String, dynamic>>((e) => <String, dynamic>{
                    ...(e ?? {}),
                  })
              .toList();
        },
        onSubmited: (values) {
          Logger().info(values, title: 'selected values');
          Get.back();

          if (values.isEmpty) {
            formHelpers
                .getComboBoxValues(ShiftSwitchVars.pegawaiIdKepada)
                .value = [];
            formHelpers.getComboBoxValues(ShiftSwitchVars.shiftIdAkhir).value =
                [];
            return;
          }

          final v = values[0];

          formHelpers.getComboBoxValues(ShiftSwitchVars.pegawaiIdKepada).value =
              [
            ComboBoxModel(
                value: v['employee']['id'], label: v['employee']['pegawaiNama'])
          ];
          formHelpers.getComboBoxValues(ShiftSwitchVars.shiftIdAkhir).value = [
            ComboBoxModel(value: v['shift']['id'], label: v['shift']['nama'])
          ];
          // from3IsErrors.value = false;
          // participants.value = [...participants, ...values];
        },
      ),
      isScrollControlled: true,
    );
  }
}
