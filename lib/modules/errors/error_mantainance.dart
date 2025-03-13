import 'package:flutter/cupertino.dart';
import 'package:trustmedis_careezy/common/constants/assets.dart';
import 'package:trustmedis_careezy/modules/errors/components/error_scafold.dart';

class ErrorMaintainance extends StatelessWidget {
  const ErrorMaintainance({super.key});

  @override
  Widget build(BuildContext context) {
    return ErrorScafold(
      title: 'Pemeliharaan Sistem',
      detail:
          "Sistem sedang dalam masa pemeliharaan, mohon tunggu sebentar dan coba lagi.",
      iconAssetPath: Assets.errorMaintainance,
    );
  }
}
