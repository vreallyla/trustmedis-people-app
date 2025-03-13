import 'package:collection/collection.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';

import 'package:trustmedis_careezy/common/widgets/cards/card_trans_filter.dart';
import 'package:trustmedis_careezy/common/widgets/cards/card_trans_row.dart';
import 'package:trustmedis_careezy/common/widgets/cards/models/card_no_data_model.dart';
import 'package:trustmedis_careezy/common/widgets/cards/models/card_trans_filter_model.dart';
import 'package:trustmedis_careezy/common/widgets/cards/models/card_trans_row_model.dart';

import 'package:trustmedis_careezy/features/data_list_with_date_n_category_filter/data_list_with_date_n_category_filter_controller.dart';
import 'package:trustmedis_careezy/features/data_list_with_date_n_category_filter/data_list_with_date_n_category_filter_model.dart';
import 'package:skeletonizer/skeletonizer.dart';
import 'package:trustmedis_careezy/common/widgets/fetch_data/fetch_data_list.dart';

class DataListWithDateAndCategoryFilter extends StatelessWidget {
  const DataListWithDateAndCategoryFilter({
    super.key,
    required this.title,
    this.noData,
    this.initCategoryValue,
    this.initGroupMonthYear,
    this.nestedKeys = 'nodes',
    this.allData = false,
    this.enablePullUp = true,
    this.enablePullDown = true,
    this.queryGraphQL,
    this.categoryOpts,
    this.statusOpts,
    this.switchReloadData = false,
    required this.onFilters,
    required this.onRow,
  });

  final String title;
  final CardNoDataModel? noData;
  final String? initCategoryValue;
  final DateTime? initGroupMonthYear;
  final String? nestedKeys;
  final bool? allData;
  final bool? switchReloadData;
  final bool? enablePullUp;
  final bool? enablePullDown;
  final String? queryGraphQL;
  final List<CardTransFilterCategory>? categoryOpts;
  final List<CardTransRowStatus>? statusOpts;
  final Map<String, dynamic> Function(
      DataListWithDateAndCategoryFilterModel data) onFilters;

  final DataListWithDateAndCategoryFilterRowModel Function(
      int i, Map<String, dynamic> data) onRow;

  @override
  Widget build(BuildContext context) {
    final c = Get.put(DataListWithDateAndCategoryFilterController());

    c.categorySelected.value = initCategoryValue ??
        (categoryOpts != null && categoryOpts!.isNotEmpty
            ? categoryOpts![0].value
            : '');

    c.switchRefreshData.value =
        switchReloadData is bool ? switchReloadData! : false;

    c.monthYearGroup.value = initGroupMonthYear ?? DateTime.now();

    c.nestedKeys.value = nestedKeys!;
    c.allData.value = allData!;

    c.queryString.value = queryGraphQL ?? '';

    final dummyData =
        (statusOpts ?? List<Map<String, dynamic>>.generate(5, (_) => {}))
            .map((e) => {'status': e is CardTransRowStatus ? e.value : null})
            .toList();

    return Obx(
      () {
        // set query variables
        c.queryVariables.value =
            onFilters(DataListWithDateAndCategoryFilterModel(
          monthYear: c.monthYearGroup.value,
          category: c.categorySelected.value,
        ));

        return Column(
          children: [
            CardTransFilter(
              title: title,
              monthYear: c.monthYearGroup.value,
              categoryValue: c.categorySelected.value,
              categoryOpts: categoryOpts,
              onChanges: c.onUpdateListFilter,
            ),
            Expanded(
              child: Skeletonizer(
                enabled: c.loading.value,
                child: FetchDataList(
                  noData: noData != null
                      ? CardNoDataModel(
                          title: noData?.title ?? 'Data Kosong',
                          subtitle: noData?.subtitle ??
                              'Tidak ada data yang ditemukan ',
                          imageAsset: noData?.imageAsset,
                          btnWidth: noData?.btnWidth,
                          btnText: noData?.btnText ?? 'Coba Lagi',
                          withBtn: noData?.withBtn ?? true,
                          onClickBtn: noData?.onClickBtn ?? () => c.getList(),
                        )
                      : null,
                  enablePullUp: enablePullUp!,
                  enablePullDown: enablePullDown!,
                  onRefresh: c.refreshList,
                  onLoad: c.nextList,
                  data: (queryGraphQL != null && !c.loading.value
                          ? c.data.toList()
                          : dummyData)
                      .mapIndexed((i, dt) {
                    final finalDt = onRow(i, dt);

                    return CardTransRow(
                      title: finalDt.title,
                      subtitle1: finalDt.subtitle1,
                      subtitle2: finalDt.subtitle2,
                      iconifyLeft: finalDt.iconifyLeft,
                      statusOpts: finalDt.statusOpts,
                      statusValue: finalDt.statusValue,
                      subtitle2Iconify: finalDt.subtitle2Iconify,
                      iconifyLeftBgColor: finalDt.iconifyLeftBgColor,
                      iconifyLeftColor: finalDt.iconifyLeftColor,
                      subtitle1Iconify: finalDt.subtitle1Iconify,
                      onTap: finalDt.onTap,
                    );
                  }).toList(),
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}
