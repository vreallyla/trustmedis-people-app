import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:trustmedis_careezy/common/constants/assets.dart';
import 'package:trustmedis_careezy/modules/errors/components/error_scafold.dart';

class ErrorNoInternet extends StatelessWidget {
  const ErrorNoInternet({super.key});

  @override
  Widget build(BuildContext context) {
    return ErrorScafold(
      title: 'Tidak Ada Internet',
      detail: "Cek koneksi internet Anda dan coba lagi.",
      iconAssetPath: Assets.errorNoInternet,
      textButton: 'Coba Lagi',
      onButtonPressed: () => Get.back(result: true),
    );
  }
}
