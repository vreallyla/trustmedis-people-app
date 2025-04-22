import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:trustmedis_careezy/common/utils/error_helpers.dart';
import 'package:trustmedis_careezy/common/widgets/buttons/button_back_or_submit_form.dart';
import 'package:trustmedis_careezy/common/widgets/layouts/scafold_transaction.dart';
import 'package:trustmedis_careezy/modules/main/screens/tabs/request/nested_screens/overtime/req_details/overtime_request_detail_controller.dart';
import 'package:trustmedis_careezy/modules/main/screens/tabs/request/nested_screens/overtime/req_details/widgets/overtime_request_detail.dart';
import 'package:trustmedis_careezy/modules/main/screens/tabs/request/nested_screens/overtime/overtime_vars.dart';

class OvertimeReqDetailScreen extends StatelessWidget {
  const OvertimeReqDetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final c = Get.put(OvertimeReqDetailController());

    return ScaffoldTransaction(
      onRefresh: () async => await c.getDetails(),
      title: "Detil ${OvertimeVars.title}",
      foot: Obx(
        () => c.loading.value
            ? const SizedBox()
            : ButtonBackOrSubmitForm(
                isSubmitDisabled: c.details[OvertimeVars.status] != 'PENDING',
                isBackDisabled: !['PENDING', 'APPROVED']
                    .contains(c.details[OvertimeVars.status]),
                onSubmit: c.onEdit,
                onBack: ErrorHelpers().toComingSoon,
                textSubmit: 'Ubah',
                textBack: 'Batalkan',
                isBackLoading: c.loadingCancel.value,
              ),
      ),
      child: const OvertimeReqDetails(),
    );
  }
}
