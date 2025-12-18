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
import 'package:trustmedis_careezy/common/widgets/buttons/button_card.dart';
import 'package:trustmedis_careezy/modules/main/main_controller.dart';
import 'package:trustmedis_careezy/modules/notification/models/notification_parse_result.dart';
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

  NotificationParseResult _buildNotificationRichText(
    Map ref,
    Map e,
    String feat,
    bool isRequest,
  ) {
    final rawTitle = ref['body'] as String? ?? '';
    String title = rawTitle;
    Widget? titleWidget;

    final localDate = DateTime.parse(e['date']).toLocal();
    final subtitle =
        '${getCurrentDate(date: localDate)} | ${getCurrentTime(date: localDate)} ${getTimezoneLabel()}';

    final pattern1 =
        r'mengajukan ' + RegExp.escape(feat) + r' pada (tanggal|pukul)';
    final pattern2 =
        r'pengajuan ' + RegExp.escape(feat) + r' anda di(tolak|setujui) oleh';
    final pattern3 = r'terdapat pengajuan ' +
        RegExp.escape(feat) +
        r' baru dari (.+?) yang perlu diverifikasi';
    final pattern4 = r'pengajuan ' +
        RegExp.escape(feat) +
        r' anda telah diverifikasi oleh (.+)$'; // <- match name di akhir
    final patterns = [pattern1, pattern2, pattern3, pattern4];

    Match? match;
    String? matchedPattern;

    for (final p in patterns) {
      try {
        final regex = RegExp(p, caseSensitive: false);
        final m = regex.firstMatch(rawTitle);
        if (m != null) {
          match = m;
          matchedPattern = p;
          break;
        }
      } catch (e) {
        // print('Invalid regex: $e');
      }
    }

    if (match != null && matchedPattern != null) {
      if (matchedPattern == pattern4) {
        final name = match.group(1) ?? '';

        titleWidget = RichText(
          text: TextSpan(
            style: const TextStyle(
              fontSize: 14,
              color: Colors.black,
              fontWeight: FontWeight.w400, // normal
            ),
            children: [
              TextSpan(
                text: rawTitle.replaceFirst(name, ''), // everything before name
              ),
              TextSpan(
                text: name,
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
            ],
          ),
        );
      } else if (matchedPattern == pattern3) {
        final featIndex = rawTitle.toLowerCase().indexOf(feat.toLowerCase());
        final featText = rawTitle.substring(featIndex, featIndex + feat.length);
        final beforeFeat = rawTitle.substring(0, featIndex);
        final afterFeat = rawTitle.substring(featIndex + feat.length);

        final dariIndex = afterFeat.toLowerCase().indexOf('dari');
        final nameStart = featIndex + feat.length + dariIndex + 5;
        final nameEnd = rawTitle.toLowerCase().indexOf('yang perlu');
        final name = rawTitle.substring(nameStart, nameEnd).trim();

        titleWidget = RichText(
          text: TextSpan(
            style: TextStyle(
                color: MColors.dark.l4,
                fontSize: 14,
                fontWeight: FontWeight.w400),
            children: [
              TextSpan(text: beforeFeat),
              TextSpan(
                  text: featText,
                  style: const TextStyle(fontWeight: FontWeight.w400)),
              const TextSpan(text: ' baru dari '),
              TextSpan(
                  text: name,
                  style: const TextStyle(fontWeight: FontWeight.bold)),
              const TextSpan(text: ' yang perlu diverifikasi.'),
            ],
          ),
        );
      } else if (isRequest) {
        final start = rawTitle.substring(0, match.start);
        final middle = rawTitle.substring(match.start, match.end);
        final end = rawTitle.substring(match.end);

        titleWidget = RichText(
          text: TextSpan(
            style: TextStyle(
                color: MColors.dark.l4,
                fontSize: 14,
                fontWeight: FontWeight.w600),
            children: [
              TextSpan(
                  text: start,
                  style: const TextStyle(fontWeight: FontWeight.bold)),
              TextSpan(
                  text: '$middle ',
                  style: const TextStyle(fontWeight: FontWeight.w400)),
              TextSpan(
                  text: end,
                  style: const TextStyle(fontWeight: FontWeight.bold)),
            ],
          ),
        );
      } else {
        final middle = rawTitle.substring(0, match.end);
        final end = rawTitle.substring(match.end);

        titleWidget = RichText(
          text: TextSpan(
            style: TextStyle(
                color: MColors.dark.l4,
                fontSize: 14,
                fontWeight: FontWeight.w400),
            children: [
              TextSpan(text: '$middle '),
              TextSpan(
                  text: end,
                  style: const TextStyle(fontWeight: FontWeight.bold)),
            ],
          ),
        );
      }
    } else {
      titleWidget = Text(
        rawTitle,
        style: TextStyle(
            color: MColors.dark.l4, fontSize: 14, fontWeight: FontWeight.w400),
      );
    }

    // icon
    final icon = ref['icon'] ?? 'tabler:user-filled';
    final iconType = ref['icon'] is String && ref['icon'].isNotEmpty
        ? ButtonCardType.network
        : ButtonCardType.iconify;
    final iconColor = ref['iconColor'] != null
        ? Color(int.parse('0xFF${ref['iconColor'].substring(1)}'))
        : MColors.grey.l6;
    final iconBgColor = ref['iconBgColor'] != null
        ? Color(int.parse('0xFF${ref['iconBgColor'].substring(1)}'))
        : MColors.grey.l3;

    return NotificationParseResult(
      title: title,
      titleWidget: titleWidget,
      subtitle: subtitle,
      icon: icon,
      iconType: iconType,
      iconColor: iconColor,
      iconBgColor: iconBgColor,
    );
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

        // Default values
        String title = 'Tidak diketahui';
        Widget? titleWidget;
        String subtitle =
            getCurrentDate(date: DateTime.parse(e['date']).toLocal());
        NotificationEnum type = NotificationEnum.others;
        String icon = 'tabler:brand-unity';
        Color iconColor = MColors.grey.l6;
        Color iconBgColor = MColors.grey.l2;
        ButtonCardType iconType = ButtonCardType.iconify;
        void Function()? onDirect;

        final ref = e['content'] ?? {};
        final typeString = ref['type'];
        final isRequest =
            ref['type']?.toString().startsWith('REQUEST_') ?? false;

        // Shared notification render handler
        void handleWrite(String feat, NotificationEnum setType) {
          final result = _buildNotificationRichText(ref, e, feat, isRequest);
          title = result.title;
          titleWidget = result.titleWidget;
          type = setType;
          icon = result.icon;
          iconColor = result.iconColor;
          iconBgColor = result.iconBgColor;
          iconType = result.iconType;
          subtitle = result.subtitle;
        }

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

        // Leave
        if (['REQUEST_LEAVE', 'APPROVAL_LEAVE'].contains(typeString)) {
          handleWrite(
              'cuti',
              isRequest
                  ? NotificationEnum.leaveRequest
                  : NotificationEnum.leaveApproval);

          onDirect = () async {
            final routeBase = (ref['navigate_to'] ?? '').split(':id')[0];
            final routeWithId = (ref['navigate_to'] ?? '')
                .replaceAll(':id', '${ref['data']?['id']}');
            Get.toNamed(routeBase);
            await Future.delayed(const Duration(milliseconds: 500));
            Get.toNamed(routeWithId);
          };
        }

        return NotificationModel(
          id: id,
          title: title,
          subtitle: subtitle,
          type: type,
          icon: icon,
          iconColor: iconColor,
          iconBgColor: iconBgColor,
          onDirect: onDirect,
          titleWidget: titleWidget,
          iconType: iconType,
        );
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
