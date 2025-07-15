import 'package:get/get.dart';
import 'package:trustmedis_careezy/common/constants/assets.dart';
import 'package:trustmedis_careezy/common/constants/loading_keys.dart';
import 'package:trustmedis_careezy/common/constants/message.dart';
import 'package:trustmedis_careezy/common/controllers/auth_global_controller.dart';
import 'package:trustmedis_careezy/common/controllers/loading_controller.dart';
import 'package:trustmedis_careezy/common/models/dialog_message_model.dart';
import 'package:trustmedis_careezy/common/models/dialog_w_input_model.dart';
import 'package:trustmedis_careezy/common/models/toast_message_model.dart';
import 'package:trustmedis_careezy/common/queries/transactions/requests/r_leave_query_old.dart';
import 'package:trustmedis_careezy/common/utils/dialog_helpers.dart';
import 'package:trustmedis_careezy/common/utils/graphql_helpers.dart';
import 'package:trustmedis_careezy/common/utils/toast_helpers.dart';
import 'package:trustmedis_careezy/modules/main/screens/tabs/request/nested_screens/shift/shift_switch_accept/models/shift_switch_accept_tab_model.dart';
import 'package:trustmedis_careezy/modules/main/widgets/t_approval_common/t_approval_common_model.dart';

import 'package:trustmedis_careezy/modules/main/widgets/t_leave_detail/t_leave_detail_vars.dart';
import 'package:intl/intl.dart';

class TLeaveDetailController extends GetxController {
  final String screenName = 'leave';

  final vars = TLeaveDetailVars().obs;

  final graphql = GraphQLHelper();

  final approvalsTemp = <TApprovalCommongModel>[].obs;

  final authC = Get.find<AuthCredentialController>();

  final loadingC = Get.find<LoadingController>();
  final loadingKey = LoadingKeys.preview;
  bool isLoading() => loadingC.getVars(loadingKey);

  // foot vars
  final isBtnDisabled = true.obs;
  final showBtnFoot = false.obs;

  @override
  void onReady() {
    getData();

    super.onReady();
  }

  Future<void> getData() async {
    final String id = vars.value.leaveId.toString();

    showBtnFoot.value = false;

    if (vars.value.leaveId == null) {
      Get.back();
      await Future.delayed(const Duration(milliseconds: 150));
      DialogHelpers().run(
        const DialogMessageModel(
            message: 'leave\'s id not found!',
            typeMsg: DialogMessageType.error),
      );
      return;
    }

    final fetch = await graphql.run(
      RLeaveQuery.reqDetails,
      loadingKey: loadingKey,
      variables: {'leaveId': id},
    );

    if (fetch == null) return;

    final Map<String, dynamic> response = fetch;

    final Map userData = response['pegawai'] ?? {};
    final Map leaveType = response['jenisCuti'] ?? {};
    final List approvalProgress = response['approvals'] ?? [];

    approvalsTemp.value = approvalProgress.map((e) {
      final employee = e['pegawai'] is Map ? e['pegawai'] : {};
      final userData = employee['user'] is Map ? employee['user'] : {};
      final role = employee['posisi'] is Map ? employee['posisi'] : {};

      return TApprovalCommongModel(
        name: employee['pegawaiNama'] ?? '',
        role: role['jabatan_nama'] ?? '',
        status: e['status'] ?? '',
        photoUrl: userData['profilePhotoUrl'] ?? '',
        comment: e['comment'] ?? '',
      );
    }).toList();

    String reqStatus = RLeaveQuery.statusPending;

    // TODO:: ADD COND -> WHEN OUT OF DATE BY TODAY
    if (approvalProgress.isEmpty ||
        approvalProgress.any(
            (element) => element['status'] == RLeaveQuery.statusRejected)) {
      reqStatus = RLeaveQuery.statusRejected;
    } else if (approvalProgress
            .where((element) => element['status'] == RLeaveQuery.statusApproved)
            .length ==
        approvalProgress.length) {
      reqStatus = RLeaveQuery.statusApproved;
    }

    final int approvalIndex = approvalProgress.indexWhere(
        (element) => element['id'] == vars.value.approvalId.toString());

    // check is pending -> show button footer
    showBtnFoot.value = vars.value.approvalId != null &&
        approvalIndex >= 0 &&
        (approvalProgress[approvalIndex] ?? {})['status'] ==
            RLeaveQuery.statusPending;

    //  disabled confirm button
    isBtnDisabled.value = vars.value.approvalId != null &&
        approvalIndex > 0 &&
        (approvalProgress[approvalIndex - 1] ?? {})['status'] !=
            RLeaveQuery.statusApproved;

    //END: check status

    vars.value.updateData({
      TLeaveDetailVars.kStatus: ShiftSwitchAcceptTabtModel.tabs
          .firstWhere((element) => element.value == reqStatus)
          .label,
      TLeaveDetailVars.kEmployeNumb: userData['pegawaiNomor'] ?? '-',
      TLeaveDetailVars.kName: userData['pegawaiNama'] ?? 'Anonim',
      TLeaveDetailVars.kLeaveType: leaveType['name'] ?? '-',
      TLeaveDetailVars.kStartDate: response['tanggalAwal'] != null
          ? DateFormat.yMMMMd().format(DateTime.parse(response['tanggalAwal']))
          : '-',
      TLeaveDetailVars.kEndDate: response['tanggalAkhir'] != null
          ? DateFormat.yMMMMd().format(DateTime.parse(response['tanggalAkhir']))
          : '-',
      TLeaveDetailVars.kTotalDay: response['jumlahHari'] != null
          ? "${response['jumlahHari']} Day${int.parse(response['jumlahHari'].toString()) > 1 ? 's' : ''}"
          : '-',
      TLeaveDetailVars.kReason: response['alasan'] ?? '-',
    });

    vars.value.updateColor({
      TLeaveDetailVars.kStatus: ShiftSwitchAcceptTabtModel.statusColors
          .firstWhere((element) => element.value == reqStatus)
          .color,
    });
  }

  void onApprove() {
    if (vars.value.approvalId == null) return;

    final String employeeName =
        vars.value.getValue(TLeaveDetailVars.kName) ?? 'Anonim';

    DialogHelpers().withInput(
      DialogWithInputModel(
        label: 'Comment',
        isRequired: true,
        title: vars.value.approveConfirmTitle,
        message: vars.value.approveConfirmMsg(employeeName),
        iconSvgPath: Assets.dialogPeople,
        buttonTextConfirm: 'Yes',
        onConfirmed: (value) async {
          try {
            final comment = value;

            Get.back();

            final fetch = await graphql.run(
              RLeaveQuery.approve,
              loadingKey: LoadingKeys.global,
              isMutate: true,
              showError: true,
              variables: {
                "status": RLeaveQuery.statusApproved,
                "approvalId": vars.value.approvalId,
                "level": authC.isStaff() ? 1 : 2,
                'comment': comment,
              },
            );

            if (fetch == null) return;

            Get.back(result: RLeaveQuery.statusApproved);

            ToastHelpers().run(
              ToastMessageModel(
                message: Message.approve(screenName),
                typeMsg: ToastMessageType.success,
              ),
            );
          } catch (_) {
            return;
          }
        },
      ),
    );
  }

  void onReject() {
    vars.value.getValue(TLeaveDetailVars.kName) ?? 'Anonim';

    final String employeeName =
        vars.value.getValue(TLeaveDetailVars.kName) ?? 'Anonim';

    DialogHelpers().withInput(
      DialogWithInputModel(
        label: 'Comment',
        isRequired: true,
        title: vars.value.rejectConfirmTitle,
        message: vars.value.rejectConfirmMsg(
          employeeName,
        ),
        buttonTextConfirm: 'Reject',
        isDanger: true,
        onConfirmed: (value) async {
          try {
            final comment = value;
            Get.back();

            final fetch = await graphql.run(
              RLeaveQuery.approve,
              loadingKey: LoadingKeys.global,
              isMutate: true,
              showError: true,
              variables: {
                "status": RLeaveQuery.statusRejected,
                "approvalId": vars.value.approvalId,
                "level": authC.isStaff() ? 1 : 2,
                'comment': comment,
              },
            );

            if (fetch == null) return;

            Get.back(result: RLeaveQuery.statusRejected);

            ToastHelpers().run(
              ToastMessageModel(
                message: Message.reject(screenName),
                typeMsg: ToastMessageType.success,
              ),
            );
          } catch (_) {
            return;
          }
        },
      ),
    );
  }
}
