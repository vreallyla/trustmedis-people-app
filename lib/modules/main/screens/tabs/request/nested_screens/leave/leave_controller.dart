import 'package:get/get.dart';
import 'package:simfonia_hcis/common/widgets/cards/models/card_trans_filter_model.dart';
import 'package:simfonia_hcis/features/card_attendance/card_attendance_controller.dart';
import 'package:simfonia_hcis/modules/main/screens/tabs/request/nested_screens/leave/leave_vars.dart';

class LeaveController extends GetxController {
  final attendC = Get.find<CardAttendanceController>();

  final RxString tabActive = LeaveVars.tabAttendVal.obs;

  final Rx<String?> listCategory = LeaveVars.statusRowAll.obs;
  final Rx<DateTime> groupMonthYear = DateTime.now().obs;

  /// made this if you need cancel you worker
  late Worker _attendListener;

  @override
  void onInit() {
    super.onInit();

    /// Called every time the variable $_ is changed
    _attendListener = ever(tabActive, (val) {
      attendC.switchTimeIsRun.value = val == LeaveVars.tabAttendVal;
    });
  }

  @override
  void onReady() {
    super.onReady();
    attendC.switchTimeIsRun.value = true;
  }

  @override
  void onClose() {
    _attendListener.dispose();
    attendC.switchTimeIsRun.value = false;

    super.onClose();
  }

  void changeTab(String val) {
    tabActive.value = val;
  }

  void onUpdateListFilter(CardTransFilterValue resp) {
    listCategory.value = resp.category;
    groupMonthYear.value = resp.monthYear!;
  }
}
