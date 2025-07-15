import 'dart:async';

import 'package:collection/collection.dart';
import 'package:get/get.dart';

import 'package:trustmedis_careezy/common/constants/loading_keys.dart';
import 'package:trustmedis_careezy/common/controllers/dialog_message_controller.dart';
import 'package:trustmedis_careezy/common/models/dialog_message_model.dart';
import 'package:trustmedis_careezy/common/queries/attend_query.dart';
import 'package:trustmedis_careezy/common/utils/graphql_helpers.dart';
import 'package:trustmedis_careezy/common/utils/location_helpers.dart';
import 'package:trustmedis_careezy/common/utils/log.dart';

import 'package:trustmedis_careezy/modules/main/screens/tabs/home_old_2/home_vars.dart';

class HomeController extends GetxController {
  final gql = GraphQLHelper();
  final loc = LocationHelpers();

  final Rx<DateTime?> checkInDate = (null as DateTime?).obs;
  final Rx<DateTime?> checkOutDate = (null as DateTime?).obs;
  final Rx<String?> timeRunner = (null as String?).obs;
  final Rx<DateTime> countDate = DateTime.now().obs;
  final RxBool alreadyCheckin = false.obs;
  final RxBool loadingMap = true.obs;

  final dialogC = Get.find<DialogMessageConttroler>();

  // loading keys
  final String lAttendsInfo = LoadingKeys.hAttends;

  Timer? countInterval;

  late Worker alreadyCheckinWorker;

  @override
  void onInit() {
    alreadyCheckinWorker = debounce(alreadyCheckin, (bool _) => countinAttend(),
        time: const Duration(milliseconds: 500));

    super.onInit();
  }

  @override
  void onReady() {
    attendInfo();

    super.onReady();
  }

  @override
  void onClose() {
    if (countInterval != null) countInterval!.cancel();
    alreadyCheckinWorker.dispose();
    super.onClose();
  }

  void countinAttend() {
    if (countInterval != null) countInterval!.cancel();

    if (checkInDate.value == null || !alreadyCheckin.value) return;

    run() {
      final diffTime = DateTime.now().difference(checkInDate.value!);

      // Logger().info(diffTime);
      timeRunner.value = (diffTime
          .toString()
          .split(':')
          .slice(0, 2)
          .map((e) => (e.length == 1 ? '0' : '') + e)
          .toList()
          .join(':'));
    }

    run();

    countInterval = Timer.periodic(const Duration(seconds: 1), (_) {
      run();
    });
  }

  Future<void> attendInfo() async {
    try {
      final fetch = await gql.run(AttendQuery.info, loadingKey: lAttendsInfo);

      if (fetch is! Map) return;

      final status = fetch!['status'];
      final List attends = fetch['attends'] is List ? fetch['attends'] : [];

      if (status is String) {
        // impl: checkin flag
        alreadyCheckin.value = status == HomeVars.sCheckIn;

        void attendTimeWrite({bool withCheckout = false}) {
          final attendFirst = attends[0] ?? {};
          // final attendLast = attends.last ?? {};
          final checkInTime = attendFirst['checkinTime'];
          final checkOutTime = attendFirst['checkoutTime'];

          if (checkInTime is! String) return;

          checkInDate.value = DateTime.parse(checkInTime);

          if (!withCheckout || checkOutTime is! String) {
            checkOutDate.value = null;
            return;
          }

          checkOutDate.value = DateTime.parse(checkOutTime);
          timeRunner.value = checkOutDate.value!
              .difference(checkInDate.value!)
              .toString()
              .split(':')
              .slice(0, 2)
              .map((e) => (e.length == 1 ? '0' : '') + e)
              .toList()
              .join(':');
        }

        if (attends.isEmpty) {
          checkOutDate.value = null;
          checkInDate.value = null;

          return;
        }

        // write: checkin datetime & checkout datetime -> allready checkout
        attendTimeWrite(withCheckout: !alreadyCheckin.value);
      } else {
        dialogC.add(
          const DialogMessageModel(
            message: 'status data not found!',
            typeMsg: DialogMessageType.error,
          ),
        );
      }
    } catch (e, i) {
      if (e is Map && e['errors'] is List && e['errors'][0] is Map) {
        dialogC.add(const DialogMessageModel(
            message: 'Invalid data', typeMsg: DialogMessageType.error));
      }
      Logger().error({e, i});
    }
  }

  Future<void> checkLocEvent() async {
    try {
      final getLoc = await loc.determinePosition();

      final vars = {
        "checkin_map":
            "${getLoc.location.latitude},${getLoc.location.longitude}",
      };

      await Future.delayed(const Duration(milliseconds: 100));

      if (vars['checkin_map'] == null) return;

      sendAttends(map: vars['checkin_map']!, loc: getLoc.detail.title);

      // Get.bottomSheet(
      //   LocationBottomSheet(
      //     checkinMap: vars['checkin_map']!,
      //     locationTitle: getLoc.detail.title,
      //     locationDetail: getLoc.detail.detail,
      //     latitude: getLoc.location.latitude,
      //     longitude: getLoc.location.longitude,
      //   ),
      //   isScrollControlled: true,
      // );
    } catch (e, i) {
      if (e is Map && e['errors'] is List && e['errors'][0] is Map) {
        dialogC.add(const DialogMessageModel(
            message: 'Invalid data', typeMsg: DialogMessageType.error));
      }
      Logger().error({e, i});
    }
  }

  Future<void> sendAttends({
    required String map,
    required String loc,
  }) async {
    try {
      Map<String, String?> vars = {
        'map': map,
        'loc': loc,
      };

      final fetch = alreadyCheckin.value
          ? await gql.run(AttendQuery.checkout,
              loadingKey: LoadingKeys.global, isMutate: true, variables: vars)
          : await gql.run(AttendQuery.checkIn,
              loadingKey: LoadingKeys.global, isMutate: true, variables: vars);

      if (fetch is! Map) return;

      attendInfo();
    } catch (e, i) {
      if (e is Map && e['errors'] is List && e['errors'][0] is Map) {
        dialogC.add(const DialogMessageModel(
          message: 'Invalid data',
          typeMsg: DialogMessageType.error,
        ));
      }
      Logger().error({e, i});
    }
  }
}
