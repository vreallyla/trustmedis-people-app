import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pull_to_refresh_plus/pull_to_refresh_plus.dart';
import 'package:trustmedis_careezy/common/constants/assets.dart';
import 'package:trustmedis_careezy/common/controllers/auth_global_controller.dart';
import 'package:trustmedis_careezy/common/queries/transactions/notification_query.dart';
import 'package:trustmedis_careezy/common/utils/datetime_helpers.dart';
import 'package:trustmedis_careezy/common/utils/error_helpers.dart';
import 'package:trustmedis_careezy/common/utils/form_helpers.dart';
import 'package:trustmedis_careezy/common/utils/graphql_helpers.dart';
import 'package:trustmedis_careezy/common/utils/log.dart';
import 'package:trustmedis_careezy/common/utils/paginate_helpers.dart';
import 'package:trustmedis_careezy/modules/main/main_controller.dart';
import 'package:trustmedis_careezy/modules/notification/notification_model.dart';
import 'package:trustmedis_careezy/modules/notification/notification_vars.dart';
import 'package:trustmedis_careezy/styles/m_colors.dart';

class NotificationController extends GetxController {
  // paginate
  final int rowLimit = 10;
  late final PaginateHelpers paginate;

  static String vSearch = 'search';

  final gql = GraphQLHelper();
  final authC = Get.find<AuthCredentialController>();
  final mainC = Get.find<MainController>();

  final formHelpers = FormHelpers(formData: {
    vSearch: TextEditingController().obs,
    NotificationVars.dateStart: (null as DateTime?).obs,
    NotificationVars.dateEnd: (null as DateTime?).obs,
  });

  final data = <NotificationModel>[].obs;
  final loading = true.obs;

  late Worker _everStartDate;
  late Worker _everEndDate;

  @override
  void onInit() {
    super.onInit();
    paginate = PaginateHelpers(rowLimit: rowLimit);
    readAll();

    _everStartDate =
        ever(formHelpers.formData[NotificationVars.dateStart], (_) {
      if (checkDateInputInvalid()) {
        formHelpers.formData[NotificationVars.dateEnd].value = null;
      }
    });

    _everEndDate = ever(formHelpers.formData[NotificationVars.dateEnd], (_) {
      if (checkDateInputInvalid()) {
        formHelpers.formData[NotificationVars.dateStart].value = null;
      }
    });
  }

  @override
  void onReady() {
    paginate.resetOffside();
    super.onReady();
    getList();
  }

  @override
  void onClose() {
    formHelpers.dispose();
    _everStartDate.dispose();
    _everEndDate.dispose();
    Logger().info('message close');

    super.onClose();
  }

  bool checkDateInputInvalid() {
    final startDate = formHelpers.formData[NotificationVars.dateStart].value;
    final endDate = formHelpers.formData[NotificationVars.dateEnd].value;

    DateTime? firstDate = startDate != null
        ? DateTime(startDate.year, startDate.month, startDate.day)
        : null;

    DateTime? secondDate = endDate != null
        ? DateTime(endDate.year, endDate.month, endDate.day)
        : null;

    return (firstDate != null &&
        secondDate != null &&
        firstDate.isAfter(secondDate));
  }

  void resetFilter() async {
    Get.back();
    formHelpers.reset();
    paginate.resetOffside();
    await Future.delayed(const Duration(milliseconds: 250));
    getList();
  }

  void onRefresh(
    RefreshController refreshController,
  ) async {
    paginate.resetOffside();
    await getList(withoutLoading: true);
    refreshController.refreshCompleted();
  }

  void onLoad(RefreshController refreshController, int page) async {
    paginate.nextOffside();
    await getList(withoutLoading: true, isNext: true);
    refreshController.loadComplete();
  }

  Future<void> getList({
    bool withoutLoading = false,
    bool isNext = false,
  }) async {
    loading.value = true && !withoutLoading;
    final employeeID = authC.vars.value.employeeId;

    if (employeeID == null) {
      await Future.delayed(const Duration(seconds: 1));
      data.value = [];
      loading.value = false;
      return;
    }
    final dateStart = formHelpers.getDateValues(NotificationVars.dateStart);
    final dateEnd = formHelpers.getDateValues(NotificationVars.dateEnd);

    final Map<String, dynamic> vars = {
      'paging': {
        'limit': rowLimit,
        'offset': paginate.rowOffside.value,
      },
      //
      "filter": {
        "employeeID": {
          "eq": int.parse(employeeID.toString()),
        },
        "status": {"eq": "PUBLISH"},
        "isActive": {"is": true},
        "and": [
          ...(dateEnd.value != null
              ? [
                  {
                    "date": {"lte": dateParseToYmd(dateEnd.value)}
                  }
                ]
              : []),
          ...(dateStart.value != null
              ? [
                  {
                    "date": {"gte": dateParseToYmd(dateStart.value)}
                  }
                ]
              : []),
        ]
      }
    };

    final fetch =
        await gql.run(NotificationQuery.list, variables: vars, showQuery: true);

    if (fetch is! Map ||
        fetch == null ||
        fetch.keys.isEmpty ||
        fetch['__typename'] != 'NotificationConnection' ||
        fetch['nodes'] is! List) {
      return;
    }

    data.value = [
      ...(isNext ? data : []),
      ...(fetch['nodes'] ?? []).map<NotificationModel>((e) {
        String id = e['id'];
        String title = 'Tidak diketahui';
        String subtitle =
            getCurrentDateWithTime(date: DateTime.parse(e['date']).toLocal());
        NotificationEnum type = NotificationEnum.others;
        String icon = 'tabler:brand-unity';
        Color iconColor = MColors.grey.l6;
        Color iconBgColor = MColors.grey.l2;

        final ref = e['content'] ?? {};

        if (['CHECK_IN', 'CHECK_OUT']
            .contains((ref['type'] ?? '')?.toUpperCase())) {
          title = ref['title'];

          icon = ref['icon'];
          iconColor = Color(int.parse('0xFF${ref['iconColor'].substring(1)}'));
          iconBgColor =
              Color(int.parse('0xFF${ref['iconBgColor'].substring(1)}'));
          type = NotificationEnum.attendance;
        }

        if ((e['type'] ?? '')?.toUpperCase() == 'ANNOUNCEMENT') {
          final data = e['mNotif'] ?? {};
          final author = data['authorEmployee'] ?? {};

          title =
              '${author['pegawaiNama'] ?? 'Nama kosong'} Memposting Pengumuman';

          icon = (author?['filePhoto']?['pathUrl']) != null
              ? author['filePhoto']['pathUrl']
              : Assets.userPlaceHolder;

          type = NotificationEnum.announcement;
          
          id = data['id'];
          subtitle = getCurrentDateWithTime(
              date: DateTime.parse(data['date']).toLocal());
        }

        return NotificationModel(
            id: id,
            title: title,
            subtitle: subtitle,
            type: type,
            icon: icon,
            iconColor: iconColor,
            iconBgColor: iconBgColor);
      }).toList()
    ];

    // correcting query offset
    paginate.offsideCorrection(totalCount: fetch['totalCount'] ?? 0);

    if (!withoutLoading) loading.value = false;
  }

  Future<void> readAll() async {
    final employeeID = authC.vars.value.employeeId;

    if (employeeID == null) {
      return;
    }

    final fetch = await gql.run(NotificationQuery.readAll,
        isMutate: true,
        showAll: true,
        variables: {
          "employeeID": employeeID,
        });

    if (fetch == null) {
      ErrorHelpers().serveNoReacted();
    }
  }

  Future<void> submitFilter() async {
    if (!formHelpers.isValidateValid()) return;
    Get.back();
    paginate.resetOffside();
    await Future.delayed(const Duration(milliseconds: 500));
    getList();
  }
}
