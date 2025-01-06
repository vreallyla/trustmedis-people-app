import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:simfonia_hcis/common/widgets/layouts/scafold_transaction.dart';

import 'package:simfonia_hcis/modules/main/screens/tabs/request/nested_screens/dispensation/components/dispensation_data_list.dart';
import 'package:simfonia_hcis/modules/main/screens/tabs/request/nested_screens/dispensation/dispensation_controller.dart';
import 'package:simfonia_hcis/modules/main/screens/tabs/request/nested_screens/dispensation/dispensation_vars.dart';

class DispensationScreen extends StatelessWidget {
  const DispensationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final _ = Get.put(DispensationController());

    return ScaffoldTransaction(
      title: DispensationVars.title,
      child: const DispensationDataList(),
    );
  }
}
