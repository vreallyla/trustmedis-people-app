import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:simfonia_hcis/common/widgets/layouts/scafold_transaction.dart';

import 'package:simfonia_hcis/modules/main/screens/tabs/request/nested_screens/leave/widgets/leave_data_list.dart';
import 'package:simfonia_hcis/modules/main/screens/tabs/request/nested_screens/leave/leave_controller.dart';

class LeaveScreen extends StatelessWidget {
  const LeaveScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final _ = Get.put(LeaveController());

    return const ScaffoldTransaction(
      title: 'Cuti',
      child: LeaveDataList(),
    );
  }
}
