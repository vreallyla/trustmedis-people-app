import 'package:flutter/cupertino.dart';
import 'package:simfonia_hcis/common/constants/assets.dart';
import 'package:simfonia_hcis/modules/errors/components/error_scafold.dart';

class ErrorServerNoReached extends StatelessWidget {
  const ErrorServerNoReached({super.key});

  @override
  Widget build(BuildContext context) {
    return ErrorScafold(
      title: 'Server Tidak Aktif',
      detail: "Server sedang dilakukan perbaikan dan mohon menunggu sebentar.",
      iconAssetPath: Assets.errorServerNoReached,
    );
  }
}
