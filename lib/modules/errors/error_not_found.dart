import 'package:flutter/cupertino.dart';
import 'package:simfonia_hcis/common/constants/assets.dart';
import 'package:simfonia_hcis/modules/errors/components/error_scafold.dart';

class ErrorNotFound extends StatelessWidget {
  const ErrorNotFound({super.key});

  @override
  Widget build(BuildContext context) {
    return ErrorScafold(
      title: 'Data Tidak Ditemukan',
      detail:
          "Data yang kamu cari tidak ditemukan, lakukan pencarian dan coba lagi.",
      iconAssetPath: Assets.errorNotFound,
    );
  }
}
