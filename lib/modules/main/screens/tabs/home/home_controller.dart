import 'dart:async';

import 'package:get/get.dart';
import 'package:graphql/client.dart';
import 'package:sentry_flutter/sentry_flutter.dart';
import 'package:trustmedis_careezy/common/queries/transactions/notification_query.dart';
import 'package:trustmedis_careezy/common/utils/error_helpers.dart';
import 'package:trustmedis_careezy/common/utils/graphql_helpers.dart';
import 'package:trustmedis_careezy/common/utils/graphql_sub_helpers.dart';
import 'package:trustmedis_careezy/common/utils/log.dart';

import 'package:trustmedis_careezy/features/card_attendance/card_attendance_controller.dart';
import 'package:trustmedis_careezy/modules/main/main_controller.dart';
import 'package:trustmedis_careezy/modules/main/main_vars.dart';

class HomeController extends GetxController {
  final mainC = Get.find<MainController>();
  final attendC = Get.find<CardAttendanceController>();

  final gql = GraphQLHelper();
  final GraphQLSubHelpers gqlSub = GraphQLSubHelpers();

  final carouselLoading = true.obs;
  final notificationCoutLoading = true.obs;

  final carouselIndex = 0.obs;
  final carouselData = <num>[].obs;

  late StreamSubscription<QueryResult> subscription;
  final notificationCount = 0.obs;

  // Observable variable to track if the announcement is open
  final RxBool isOpenAnnouncement = false.obs;

  /// made this if you need cancel you worker
  late Worker _attendListener;

  @override
  void onInit() {
    super.onInit();

    /// Called every time the variable $_ is changed
    _attendListener = ever(mainC.menuKey, (val) {
      attendC.switchTimeIsRun.value = val == MainVars.tHome;
    });
  }

  @override
  void onReady() {
    super.onReady();
    attendC.switchTimeIsRun.value = true;

    getCountNotification();
    startSubscription();
  }

  @override
  void onClose() {
    _attendListener.dispose();
    attendC.switchTimeIsRun.value = false;
    stopSubscription();
    super.onClose();
  }

  void startSubscription() {
    // Memulai subscription dan menyimpan subscription listener
    subscription = gqlSub.run(NotificationQuery.countSub, variables: {
      "employeeId": int.parse(mainC.authC.vars.value.employeeId.toString())
    }).listen(
      (QueryResult result) {
        if (result.hasException) {
          Logger()
              .error(result.exception.toString(), title: 'Subscription error');

          Sentry.captureException(
            {
              'user': mainC.authC.vars.value.toMap,
              'message': 'RTO notification subscription',
              'error': result.exception.toString()
            },
          );
        } else {
          if (result.data == null ||
              result.data is! Map ||
              result.data!['countNotification'] is! int) {
            return;
          }
          notificationCount.value = result.data!['countNotification'];
        }
      },
    );
  }

  void stopSubscription() async {
    await subscription.cancel();
  }

  Future<void> getCountNotification() async {
    final int? employeeId = mainC.authC.vars.value.employeeId;

    notificationCoutLoading.value = true;

    if (employeeId == null) {
      await Future.delayed(const Duration(seconds: 1));
      notificationCoutLoading.value = false;
      return;
    }

    final fetch = await gql.run(
      NotificationQuery.count,
      variables: {
        "filter": {
          "employeeID": {
            "eq": int.parse(employeeId.toString()),
          },
          "readAt": {"is": null},
          "status": {"eq": "PUBLISH"},
          "isActive": {"is": true}
        }
      },
    );

    notificationCoutLoading.value = false;

    if (fetch == null || 'NotificationConnection' != fetch['__typename']) {
      return ErrorHelpers().serveNoReacted();
    }

    notificationCount.value = int.parse((fetch['totalCount'] ?? 0).toString());
  }

  Future<void> reload() async {
    await Future.wait([attendC.reload(), getCountNotification()]);
  }
}
