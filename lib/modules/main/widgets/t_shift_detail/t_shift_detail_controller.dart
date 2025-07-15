import 'package:get/get.dart';
import 'package:trustmedis_careezy/common/constants/assets.dart';
import 'package:trustmedis_careezy/common/constants/loading_keys.dart';
import 'package:trustmedis_careezy/common/constants/message.dart';
import 'package:trustmedis_careezy/common/controllers/auth_global_controller.dart';
import 'package:trustmedis_careezy/common/controllers/loading_controller.dart';
import 'package:trustmedis_careezy/common/models/dialog_w_input_model.dart';
import 'package:trustmedis_careezy/common/models/toast_message_model.dart';
import 'package:trustmedis_careezy/common/queries/transactions/requests/r_shift_query.dart';
import 'package:trustmedis_careezy/common/utils/dialog_helpers.dart';
import 'package:trustmedis_careezy/common/utils/graphql_helpers.dart';
import 'package:trustmedis_careezy/common/utils/toast_helpers.dart';
import 'package:trustmedis_careezy/modules/main/widgets/t_approval_common/t_approval_common_model.dart';
import 'package:trustmedis_careezy/modules/main/widgets/t_shift_detail/t_shift_detail_model.dart';

import 'package:trustmedis_careezy/modules/main/widgets/t_shift_detail/t_shift_detail_vars.dart';
import 'package:intl/intl.dart';

class TShiftDetailController extends GetxController {
  final vars = TShiftDetailVars().obs;

  final String screenName = 'switch shift';

  final graphql = GraphQLHelper();

  final authC = Get.find<AuthCredentialController>();

  final approvalsTemp = <TApprovalCommongModel>[].obs;

  // foot vars
  final isBtnDisabled = true.obs;
  final showBtnFoot = false.obs;

  final loadingC = Get.find<LoadingController>();
  final loadingKey = LoadingKeys.preview;

  bool isLoading() => loadingC.getVars(loadingKey);

  @override
  void onReady() {
    getData();

    super.onReady();
  }

  Future<void> getData() async {
    showBtnFoot.value = false;

    final fetch = await graphql.run(
      RShiftQuery.reqDetail,
      loadingKey: loadingKey,
      variables: {
        'id': vars.value.shitfId,
      },
    );

    if (fetch == null) return;

    final Map<String, dynamic> response = fetch;

    final Map employeeReceiver = response['pegawaiPemohon'] ?? {};
    final List approvalProgress = response['approvals'] ?? [];
    final DateTime? dateAssign = response['tanggalTukar'] != null
        ? DateTime.parse(response['tanggalTukar'])
        : null;

    final List approvals = response['approvals'] ?? [];

    approvalsTemp.value = approvals.map((e) {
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

    final int approvalIndex = approvalProgress.indexWhere(
        (element) => element['id'] == vars.value.approvalId.toString());

    // check is pending -> show button footer
    showBtnFoot.value = vars.value.approvalId != null &&
        approvalIndex >= 0 &&
        (approvalProgress[approvalIndex] ?? {})['status'] ==
            RShiftQuery.statusPending;

    //  disabled confirm button
    isBtnDisabled.value = vars.value.approvalId != null &&
        approvalIndex > 0 &&
        (approvalProgress[approvalIndex - 1] ?? {})['status'] !=
            RShiftQuery.statusApproved;

    String reqStatus = RShiftQuery.statusPending;

    // TODO:: ADD COND -> WHEN OUT OF DATE BY TODAY
    if (approvalProgress.isEmpty ||
        approvalProgress.any(
            (element) => element['status'] == RShiftQuery.statusRejected)) {
      reqStatus = RShiftQuery.statusRejected;
    } else if (approvalProgress
            .where((element) => element['status'] == RShiftQuery.statusApproved)
            .length ==
        approvalProgress.length) {
      reqStatus = RShiftQuery.statusApproved;
    }
    //END: check status

    vars.value.updateValue({
      TShiftDetailVars.kStatus: TShiftDetailModel.tabs
          .firstWhere((element) => element.value == reqStatus)
          .label,
      TShiftDetailVars.kEmployeNumb: employeeReceiver['pegawaiNomor'] ?? '-',
      TShiftDetailVars.kName: employeeReceiver['pegawaiNama'] ?? 'Anonim',
      TShiftDetailVars.kDate:
          dateAssign != null ? DateFormat.yMMMMEEEEd().format(dateAssign) : '-',
      TShiftDetailVars.kCurrShift: response['shiftAwal']['nama'] ?? '-',
      TShiftDetailVars.kNewShift: response['shiftAkhir']['nama'] ?? '-',
      TShiftDetailVars.kReason: response['alasanTukar'] ?? '-',
    });

    vars.value.updateColor({
      TShiftDetailVars.kStatus: TShiftDetailModel.statusColors
          .firstWhere((element) => element.value == reqStatus)
          .color,
    });
  }

  void onApprove() {
    if (vars.value.approvalId == null) return;

    DialogHelpers().withInput(
      DialogWithInputModel(
        label: 'Comment',
        isRequired: true,
        title: vars.value.approveConfirmTitle,
        message: vars.value.approveConfirmMsg(null),
        iconSvgPath: Assets.dialogPeople,
        buttonTextConfirm: 'Yes, Approve',
        onConfirmed: (value) async {
          try {
            final String comment = value;
            Get.back();

            final fetch = await graphql.run(
              RShiftQuery.approve,
              loadingKey: LoadingKeys.global,
              isMutate: true,
              showError: true,
              variables: {
                "status": RShiftQuery.statusApproved,
                "approvalId": vars.value.approvalId,
                'comment': comment,
              },
            );

            if (fetch == null) return;

            Get.back(result: RShiftQuery.statusApproved);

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
    DialogHelpers().withInput(
      DialogWithInputModel(
        label: 'Comment',
        isRequired: true,
        title: vars.value.rejectConfirmTitle,
        message: vars.value.rejectConfirmMsg(null),
        buttonTextConfirm: 'Reject',
        isDanger: true,
        onConfirmed: (value) async {
          try {
            final String comment = value;

            Get.back();

            final fetch = await graphql.run(
              RShiftQuery.approve,
              loadingKey: LoadingKeys.global,
              isMutate: true,
              showError: true,
              variables: {
                "status": RShiftQuery.statusRejected,
                "approvalId": vars.value.approvalId,
                'comment': comment,
              },
            );

            if (fetch == null) return;

            Get.back(result: RShiftQuery.statusRejected);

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
