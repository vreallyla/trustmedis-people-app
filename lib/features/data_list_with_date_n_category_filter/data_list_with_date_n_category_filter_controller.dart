import 'dart:async';

import 'package:get/get.dart';
import 'package:pull_to_refresh_plus/pull_to_refresh_plus.dart';
import 'package:trustmedis_careezy/common/utils/graphql_helpers.dart';
import 'package:trustmedis_careezy/common/utils/paginate_helpers.dart';
import 'package:trustmedis_careezy/common/widgets/cards/models/card_trans_filter_model.dart';

class DataListWithDateAndCategoryFilterController extends GetxController {
  // paginate
  final int rowLimit = 10;
  late final PaginateHelpers paginate;

  final nestedKeys = ''.obs;
  final allData = false.obs;

  // init graphql utils
  final gql = GraphQLHelper();

  final Rx<DateTime> monthYearGroup = DateTime.now().obs;
  final queryVariables = {}.obs;
  final queryString = ''.obs;
  final filters = {}.obs;
  final categorySelected = ''.obs;
  final data = [].obs;
  final switchRefreshData = false.obs;

  final loading = true.obs;

  ///  worker
  late Worker categoryFilterWorker;
  late Worker monthYearFilterWorker;
  late Worker switchRefreshDataWorker;
  Timer? filterDebounce;

  @override
  void onInit() {
    super.onInit();

    paginate = PaginateHelpers(rowLimit: rowLimit);

    categoryFilterWorker =
        ever(categorySelected, (val) => onFilter(val, monthYearGroup.value));
    monthYearFilterWorker =
        ever(monthYearGroup, (val) => onFilter(categorySelected.value, val));
    switchRefreshDataWorker = ever(switchRefreshData,
        (val) => onFilter(categorySelected.value, monthYearGroup.value));
  }

  @override
  void onReady() {
    super.onReady();
    paginate.resetOffside();
  }

  @override
  void onClose() {
    categoryFilterWorker.dispose();
    monthYearFilterWorker.dispose();
    switchRefreshDataWorker.dispose();
    filterDebounce?.cancel();
    super.onClose();
  }

  Future<void> getList({
    bool withoutLoading = false,
    bool isNext = false,
  }) async {
    loading.value = true && !withoutLoading;

    final Map<String, dynamic> vars = {
      'paging': {
        'limit': rowLimit,
        'offset': paginate.rowOffside.value,
      },
      ...queryVariables
    };

    if (queryString.value.isEmpty) {
      await Future.delayed(const Duration(milliseconds: 1500));
      loading.value = false;
      return;
    }

    final fetch = await gql.run(queryString.value,
        variables: vars, showAll: allData.value, showQuery: true);

    if (fetch is! Map || fetch == null || fetch.keys.isEmpty) return;

    dynamic resp = fetch;

    for (final key in nestedKeys.value.split('.')) {
      resp = resp[key];
    }

    data.value = [...(isNext ? data : []), ...(resp ?? [])];

    // correcting query offset
    paginate.offsideCorrection(totalCount: fetch['totalCount'] ?? 0);

    if (!withoutLoading) loading.value = false;
  }

  void onFilter(String category, DateTime monthYear) {
    if (filterDebounce != null && filterDebounce!.isActive) {
      filterDebounce!.cancel();
    }

    filterDebounce = Timer(const Duration(milliseconds: 250), () {
      paginate.resetOffside();

      getList();
    });
  }

  void onUpdateListFilter(CardTransFilterValue resp) {
    if (resp.monthYear != null) monthYearGroup.value = resp.monthYear!;
    if (resp.category != null) categorySelected.value = resp.category!;
  }

  void refreshList(RefreshController controller) async {
    paginate.resetOffside();
    await getList(withoutLoading: true);
    controller.refreshCompleted();
  }

  void nextList(RefreshController controller, _) async {
    paginate.nextOffside();
    await getList(withoutLoading: true, isNext: true);
    controller.loadComplete();
  }
}
