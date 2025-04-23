import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:trustmedis_careezy/common/utils/error_helpers.dart';
import 'package:trustmedis_careezy/common/widgets/buttons/button_back_or_submit_form.dart';
import 'package:trustmedis_careezy/common/widgets/layouts/scafold_transaction.dart';
import 'package:trustmedis_careezy/features/forgot_attend_menu/forgot_overtime/req_details/forgot_overtime_req_detail_controller.dart';
import 'package:trustmedis_careezy/features/forgot_attend_menu/forgot_overtime/forgot_overtime_vars.dart';
import 'package:trustmedis_careezy/features/forgot_attend_menu/forgot_overtime/widgets/forgot_overtime_details.dart';

class ForgotOvertimeReqDetailScreen extends StatelessWidget {
  const ForgotOvertimeReqDetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final c = Get.put(ForgotOvertimeReqDetailController());

    return ScaffoldTransaction(
        onRefresh: () async => await c.getDetails(),
        title: "Detil ${ForgotOvertimeVars.title}",
        foot: Obx(
          () {
            return c.loading.value
                ? const SizedBox()
                : ButtonBackOrSubmitForm(
                    isSubmitDisabled:
                        c.details[ForgotOvertimeVars.status] != 'PENDING',
                    isBackDisabled: !['PENDING']
                        .contains(c.details[ForgotOvertimeVars.status]),
                    onSubmit: c.onEdit,
                    onBack: ErrorHelpers().toComingSoon,
                    textSubmit: 'Ubah',
                    textBack: 'Batalkan',
                    isBackLoading: c.loadingCancel.value,
                  );
          },
        ),
        child: Obx(() {
          final kEmployeeCode =
              c.employeeDetails[ForgotOvertimeVars.employeeCode];
          final kDivisi = (c.employeeDetails["divisi"] ?? {})['name'];
          final kSubDivisi = (c.employeeDetails["subDivisi"] ?? {})['name'];
          final kEmployeeName =
              c.employeeDetails[ForgotOvertimeVars.employeeName];
          final kCheckinTime = c.details[ForgotOvertimeVars.checkinTime];
          final kCheckoutTime = c.details[ForgotOvertimeVars.checkoutTime];
          final kDescription = c.details[ForgotOvertimeVars.description];
          final kEntryDate = c.details[ForgotOvertimeVars.entryDate];
          final kExitDate = c.details[ForgotOvertimeVars.exitDate];
          final kType = c.details[ForgotOvertimeVars.type];
          final kStatus = c.details[ForgotOvertimeVars.status];
          final kComment = c.comment.value;

          return ForgotOvertimeDetails(
            isLoading: c.loading.value,
            employeeCode: kEmployeeCode,
            division: kDivisi,
            subDivision: kSubDivisi,
            employeeName: kEmployeeName,
            checkinTime: kCheckinTime,
            checkoutTime: kCheckoutTime,
            description: kDescription,
            entryDate: kEntryDate,
            exitDate: kExitDate,
            type: kType,
            status: kStatus,
            comment: c.details[ForgotOvertimeVars.status] == 'CANCELLED'
                ? c.details[ForgotOvertimeVars.cancellationReason]
                : kComment,
          );
        }));
  }
}
