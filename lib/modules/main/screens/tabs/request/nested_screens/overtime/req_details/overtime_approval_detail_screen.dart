import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:simfonia_hcis/common/widgets/layouts/scafold_transaction.dart';
import 'package:simfonia_hcis/modules/main/screens/tabs/request/nested_screens/overtime/req_details/overtime_approval_detail_controller.dart';
import 'package:simfonia_hcis/modules/main/screens/tabs/request/nested_screens/overtime/req_details/widgets/overtime_approval_detail.dart';
import 'package:simfonia_hcis/modules/main/screens/tabs/request/nested_screens/overtime/overtime_vars.dart';

class OvertimeReqDetailScreen extends StatelessWidget {
  const OvertimeReqDetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final c = Get.put(OvertimeReqDetailController());

    return ScaffoldTransaction(
      onRefresh: () async => await c.getDetails(),
      title: "Detil ${OvertimeVars.title}",
      child: const OvertimeReqDetails(),
    );
  }
}
