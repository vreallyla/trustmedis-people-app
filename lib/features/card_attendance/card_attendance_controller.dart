import 'dart:async';

import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:trustmedis_careezy/common/constants/assets.dart';
import 'package:trustmedis_careezy/common/constants/config.dart';
import 'package:trustmedis_careezy/common/constants/keys.dart';
import 'package:trustmedis_careezy/common/constants/loading_keys.dart';
import 'package:trustmedis_careezy/common/controllers/auth_global_controller.dart';
import 'package:trustmedis_careezy/common/controllers/dialog_message_controller.dart';
import 'package:trustmedis_careezy/common/controllers/loading_controller.dart';
import 'package:trustmedis_careezy/common/models/dialog_message_model.dart';
import 'package:trustmedis_careezy/common/queries/attend_query.dart';
import 'package:trustmedis_careezy/common/utils/datetime_helpers.dart';
import 'package:trustmedis_careezy/common/utils/device_security.dart';
import 'package:trustmedis_careezy/common/utils/graphql_helpers.dart';
import 'package:trustmedis_careezy/common/utils/location_helpers.dart';
import 'package:trustmedis_careezy/common/utils/log.dart';
import 'package:trustmedis_careezy/features/card_attendance/card_attendace_vars.dart';
import 'package:trustmedis_careezy/common/widgets/typography/m_text.dart';
import 'package:trustmedis_careezy/common/widgets/typography/models/m_text_model.dart';
import 'package:trustmedis_careezy/features/card_attendance/models/attend_model.dart';
import 'package:trustmedis_careezy/features/card_attendance/widgets/location_bottom_sheet.dart';
import 'package:sentry_flutter/sentry_flutter.dart';
import 'package:trustmedis_careezy/flavors.dart';

// test
class CardAttendanceController extends GetxController {
  final loadingMap = true.obs;
  final Rx<AttendModel> attendData = AttendModel().obs;

  final authC = Get.find<AuthCredentialController>();
  final loadingC = Get.find<LoadingController>();

  // Unit Kerja
  final branch = 'Rumah Sakit Trustmedis';

  // GraphQL helper instance
  final gql = GraphQLHelper();

  // Location helper instance
  final loc = LocationHelpers();

  final RxBool switchTimeIsRun = false.obs;

  // Observable variables for check-in and check-out dates
  final Rx<DateTime?> checkInDate = (null as DateTime?).obs;
  final Rx<DateTime?> checkOutDate = (null as DateTime?).obs;

  // Observable variable for attendance timer
  final Rx<int> attendHours = 0.obs;
  final Rx<int> attendMinutes = 0.obs;
  final Rx<int> attendSeconds = 0.obs;

  // Observable variable for time runner
  final Rx<String?> timeRunner = (null as String?).obs;

  // Observable variable for current date
  final Rx<DateTime> countDate = DateTime.now().obs;
  // Observable variable to track if the user has already checked in
  final RxBool alreadyCheckin = false.obs;

  // Dialog message controller instance
  final dialogC = Get.find<DialogMessageConttroler>();

  // Variables to store the current time and date
  final timeNow = RxString(getCurrentTime());
  final dateNow = RxString(getCurrentDate());
  final timeZone = RxString(getTimezoneLabel());

  // Loading key for attendance info
  final String lAttendsInfo = LoadingKeys.hAttends;

  // Timer for counting interval
  Timer? countInterval;

  // Worker to debounce alreadyCheckin changes
  late Worker alreadyCheckinWorker;

  // Timer for interval date & time
  Timer? dateInterval;

  // Timer for interval run attend
  Timer? runAttendInterval;

  /// made this if you need cancel you worker
  late Worker _everDateTime;

  @override
  void onInit() {
    // Initialize the debounce worker for alreadyCheckin
    alreadyCheckinWorker = debounce(alreadyCheckin, (_) => countinAttend(),
        time: const Duration(milliseconds: 500));

    super.onInit();
    Logger().info(
        DateTime.now().add(Duration(minutes: 5)).difference(DateTime.now()),
        title: 'TEST');

    /// Called every time the variable $_ is changed
    _everDateTime = ever(switchTimeIsRun, (_) {
      reload();
      runDateAndTime();
      countinAttend();
    });
  }

  @override
  void onClose() {
    // Cancel the interval timer if it exists
    if (countInterval != null && countInterval?.isActive == true) {
      countInterval!.cancel();
    }
    if (dateInterval != null && dateInterval?.isActive == true) {
      dateInterval!.cancel();
    }
    if (runAttendInterval != null && runAttendInterval?.isActive == true) {
      runAttendInterval!.cancel();
    }

    // Dispose the debounce worker
    alreadyCheckinWorker.dispose();
    _everDateTime.dispose();

    super.onClose();
  }

  Future<void> reload() async {
    if (!switchTimeIsRun.value) return;

    await attendInfo();
  }

  void runDateAndTime() {
    if (dateInterval != null) dateInterval!.cancel();

    if (!switchTimeIsRun.value) return;

    dateInterval = Timer.periodic(const Duration(seconds: 1), (_) {
      final currentDate = getCurrentDate();
      final currentTime = getCurrentTime();
      final currTimeZone = getTimezoneLabel();

      if (dateNow.value != currentDate) dateNow.value = currentDate;
      if (timeNow.value != currentTime) timeNow.value = currentTime;
      if (timeZone.value != currTimeZone) timeZone.value = currTimeZone;
    });
  }

  // Function to handle attendance counting
  void countinAttend() {
    // Cancel the interval timer if it exists
    if (countInterval != null) countInterval!.cancel();

    // Return if check-in date is null or user has not checked in
    if (checkInDate.value == null ||
        !alreadyCheckin.value ||
        !switchTimeIsRun.value) {
      return;
    }

    // Set up a periodic timer to update the time runner every second
    countInterval = Timer.periodic(const Duration(seconds: 1), (_) {
      final diffTime = DateTime.now().difference(checkInDate.value!);

      final refs = diffTime.toString().split(':');

      attendHours.value = int.parse(refs[0]);
      attendMinutes.value = int.parse(refs[1]);
      attendSeconds.value = int.parse(refs[2].split('.')[0]);

      // Update the time runner with the formatted time difference
      timeRunner.value = (diffTime
          .toString()
          .split(':')
          .slice(0, 2)
          .map((e) => (e.length == 1 ? '0' : '') + e)
          .toList()
          .join(':'));
    });
  }

  // Function to fetch attendance info
  Future<void> attendInfo() async {
    try {
      final fetch = await gql.run(AttendQuery.info, loadingKey: lAttendsInfo);

      if (fetch is! Map || fetch == null || fetch.keys.isEmpty) return;

      final status = fetch['status'];
      final List attends = fetch['attends'] is List ? fetch['attends'] : [];

      if (status is String) {
        // Update the alreadyCheckin flag based on the status
        alreadyCheckin.value = status == CardAttendanceVars.sCheckIn;

        // Function to write attendance times
        void attendTimeWrite({bool withCheckout = false}) {
          final attendFirst = attends[0] ?? {};
          final checkInTime = attendFirst['checkinTime'];
          final checkOutTime = attendFirst['checkoutTime'];

          if (checkInTime is! String) return;

          checkInDate.value = DateTime.parse(checkInTime).toLocal();

          if (!withCheckout || checkOutTime is! String) {
            checkOutDate.value = null;
            return;
          }

          checkOutDate.value = DateTime.parse(checkOutTime).toLocal();
          timeRunner.value = checkOutDate.value!
              .difference(checkInDate.value!)
              .toString()
              .split(':')
              .slice(0, 2)
              .map((e) => (e.length == 1 ? '0' : '') + e)
              .toList()
              .join(':');

          final diffTime = checkOutDate.value!.difference(checkInDate.value!);

          final refs = diffTime.toString().split(':');

          attendHours.value = int.parse(refs[0]);
          attendMinutes.value = int.parse(refs[1]);
          attendSeconds.value = int.parse(refs[2].split('.')[0]);

          attendHours.value = int.parse(refs[0]);
          attendMinutes.value = int.parse(refs[1]);
          attendSeconds.value = int.parse(refs[2].split('.')[0]);
        }

        if (attends.isEmpty) {
          checkOutDate.value = null;
          checkInDate.value = null;

          return;
        }

        // Write check-in and check-out times if the user has already checked out
        attendTimeWrite(withCheckout: !alreadyCheckin.value);
      } else {
        // Show an error dialog if the status data is not found
        dialogC.add(
          const DialogMessageModel(
            message: 'status data not found!',
            typeMsg: DialogMessageType.error,
          ),
        );
      }
    } catch (e) {
      if (GetKeys.checkError(e)) return;

      // Handle errors and show an error dialog
      if (e is Map && e['errors'] is List && e['errors'][0] is Map) {
        dialogC.add(const DialogMessageModel(
            message: 'Invalid data', typeMsg: DialogMessageType.error));
      }
    }
  }

  // Function to handle location check event
  Future<bool> checkLocEvent(
      {bool isOpened = false, bool withLoading = true}) async {
    final getLoc = await loc.determinePosition(withLoading: withLoading);

    // except if you need to check if the location is mocked
    if (getLoc.isMock && F.appFlavor!= Flavor.production) {
      if (isOpened) {
        Get.back();
      }
      dialogC.add(DialogMessageModel(
        message:
            'Sistem mendeteksi kemungkinan manipulasi lokasi. Pastikan GPS perangkat Anda dalam keadaan normal dan coba kembali.',
        title: 'Deteksi Kecurangan',
        iconSvgPath: Assets.attendanceRedPersonMark,
        typeMsg: DialogMessageType.error,
      ));
      return false;
    }

    // except if device is rooted or developer mode is enabled
    if (F.appFlavor!= Flavor.production &&
        (await DeviceSecurity.isDeveloperModeEnabled() ||
            await DeviceSecurity.isDeviceRooted())) {
      if (isOpened) {
        Get.back();
      }
      dialogC.add(DialogMessageModel(
        message:
            'Sistem mendeteksi bahwa Developer Mode atau Root Mode sedang aktif. Untuk keamanan dan mencegah manipulasi lokasi, Anda harus menonaktifkannya sebelum melanjutkan absensi.',
        title: 'Developer Mode/Root Mode Aktif',
        iconSvgPath: Assets.attendanceSwitch,
        typeMsg: DialogMessageType.error,
      ));
      return false;
    }

    attendData.value = attendData.value.copyWith(
      title: getLoc.detail.title,
      lat: getLoc.location.latitude,
      long: getLoc.location.longitude,
    );

    return true;
  }

  Future<void> openConfirmAtteds({bool isOpenBottomSheet = true}) async {
    if (await checkLocEvent(isOpened: !isOpenBottomSheet) == false) {
      return;
    }
    final vars = {
      "checkin_map":
          "${attendData.value.lat ?? 0},${attendData.value.long ?? 0}",
    };

    try {
      final fetch = await gql.run(
        AttendQuery.checkRadiusDistances,
        showError: false,
        loadingKey: LoadingKeys.global,
        isMutate: true,
        variables: {
          'latLong': vars['checkin_map'],
        },
      );

      if (fetch is! Map || fetch == null || fetch.keys.isEmpty) throw '';

      final attendRefs = fetch['radiusAttendances'] ?? [];

      if (fetch['shift'] == null) {
        dialogC.add(
          DialogMessageModel(
            message:
                'Absensi tidak dapat dilakukan karena Anda tidak memiliki jadwal shift hari ini.',
            title: 'Gagal Absensi',
            iconSvgPath: Assets.attendanceErrorNoShift,
            typeMsg: DialogMessageType.error,
          ),
        );
        return;
      }

      attendData.value = attendData.value.copyWith(
        details: attendRefs
            .map<AttendDetailModel>(
              (e) => AttendDetailModel(
                radiusDistances: e['distanceToRadius'] ?? 0,
                unitRadius: e['name'],
              ),
            )
            .toList(),
      );

      if (!isOpenBottomSheet) return;

      Get.bottomSheet(
        LocationBottomSheet(
          onSubmit: () {
            Logger().info({vars});

            sendAttends(
                map:
                    "${attendData.value.lat ?? 0},${attendData.value.long ?? 0}",
                loc: attendData.value.title ?? '-');
          },
        ),
        isScrollControlled: true,
      );
    } catch (e, i) {
      loadingMap.value = false;

      await Sentry.captureException(
        e,
        stackTrace: i,
      );

      loadingC.globalFalse();

      if (GetKeys.checkError(e)) return;

      dialogC.add(
        DialogMessageModel(
          message: e is Map && e['message'] is String
              ? e['message']
              : 'Silakan coba lagi atau konfirmasi ke admin jika masih terjadi kendala',
          title: 'Gagal Absensi',
          typeMsg: DialogMessageType.error,
        ),
      );
    }

    // final message = alreadyCheckin.value
    //     ? 'Anda akan melakukan Kehadiran Keluar. Anda yakin untuk melanjutkan?'
    //     : 'Anda akan melakukan Kehadiran Masuk.  Anda yakin untuk melanjutkan?';

    // final btnText = !alreadyCheckin.value ? 'Ya, Masuk' : 'Ya, Keluar';

    // Get.bottomSheet(
    //   BottomSheetConfirm(
    //     title: 'Konfirmasi Kehadiran',
    //     message: message,
    //     btnSubmitText: btnText,
    //     isDanger: alreadyCheckin.value,
    //     onSubmit: () {
    //       Get.back();
    //       checkLocEvent();
    //     },
    //   ),
    //   isScrollControlled: true,
    // );
  }

  // Function to send attendance data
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
          ? await gql.run(
              AttendQuery.checkout,
              showError: false,
              loadingKey: LoadingKeys.global,
              isMutate: true,
              variables: vars,
            )
          : await gql.run(
              AttendQuery.checkIn,
              showError: false,
              loadingKey: LoadingKeys.global,
              isMutate: true,
              variables: vars,
            );

      if (fetch is! Map || fetch == null || fetch.keys.isEmpty) return;
      Get.back();
    } catch (e) {
      await Future.delayed(const Duration(milliseconds: 150));

      loadingMap.value = true;
      await openConfirmAtteds(isOpenBottomSheet: false);
      loadingMap.value = false;

      if (GetKeys.checkError(e)) return;

      if (e is Map && e['message'] is String) {
        if (e['message'].toString().startsWith(
            'Gagal absen dikarenakan tidak dalam jangkauan radius absensi. Masuklah')) {
          dialogC.add(DialogMessageModel(
            message: e['message'],
            title: 'Gagal Presensi',
            iconSvgPath: Assets.attendanceLoc,
            typeMsg: DialogMessageType.error,
          ));
        } else if ('Gagal absen dikarenakan tidak dalam jangkauan radius absensi.' ==
            e['message']) {
          dialogC.add(DialogMessageModel(
            message: e['message'],
            title: 'Gagal Presensi',
            iconSvgPath: Assets.attendanceErrorOutOfRadius,
            typeMsg: DialogMessageType.error,
          ));
        } else if ('Gagal absen dikarenakan data shift pegawai tidak ditemukan.' ==
            e['message']) {
          dialogC.add(DialogMessageModel(
            message: e['message'],
            title: 'Gagal Presensi',
            iconSvgPath: Assets.attendanceErrorNoShift,
            typeMsg: DialogMessageType.error,
          ));
        } else if ('Data master radius absensi tidak ditemukan.' ==
            e['message']) {
          dialogC.add(DialogMessageModel(
            message: e['message'],
            title: 'Gagal Presensi',
            buttonChild: const MText(
              text: 'Coba Lagi',
              level: MTextLevel.sm,
              color: Colors.white,
            ),
            iconSvgPath: Assets.attendanceShiftNotRegistered,
            typeMsg: DialogMessageType.error,
          ));
        } else if ('Gagal absen dikarenakan belum memasuki waktu checkout.' ==
            e['message']) {
          dialogC.add(DialogMessageModel(
            message: e['message'],
            title: 'Gagal Presensi',
            iconSvgPath: Assets.attendanceErrorHoliday,
            typeMsg: DialogMessageType.error,
          ));
        } else {
          dialogC.add(DialogMessageModel(
            message: e['message'],
            title: 'Gagal Presensi',
            typeMsg: DialogMessageType.error,
          ));
        }
      } else {
        if (GetKeys.checkError(e)) return;

        // Handle errors and show an error dialog
        if (e is Map && e['errors'] is List && e['errors'][0] is Map) {
          dialogC.add(const DialogMessageModel(
            message: 'Invalid data',
            typeMsg: DialogMessageType.error,
          ));
        }
      }
    } finally {
      await attendInfo();
    }
  }
}
