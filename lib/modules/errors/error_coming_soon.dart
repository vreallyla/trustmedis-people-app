import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:trustmedis_careezy/common/constants/assets.dart';
import 'package:trustmedis_careezy/modules/errors/components/error_scafold.dart';

class ErrorComingSoon extends StatelessWidget {
  const ErrorComingSoon({super.key});

  @override
  Widget build(BuildContext context) {
    return ErrorScafold(
      title: 'Segera Hadir',
      detail:
          "Fitur sedang dalam pengembangan. mohon tunggu sebentar dan coba lagi.",
      iconAssetPath: Assets.errorComingSoon,
    );
  }
}
