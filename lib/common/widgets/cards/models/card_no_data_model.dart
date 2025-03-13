import 'package:trustmedis_careezy/common/constants/assets.dart';

class CardNoDataModel {
  final String title;
  final String subtitle;
  final String? imageAsset;
  final String btnText;
  final bool withBtn;
  final double? btnWidth;
  final void Function()? onClickBtn;
  final String defaultNoDataImage = Assets.infoNoData;

  CardNoDataModel({
    this.title = 'Data Kosong',
    this.subtitle = 'Tidak ada data yang ditemukan',
    this.imageAsset,
    this.btnText = 'Coba Lagi',
    this.withBtn = false,
    this.onClickBtn,
    this.btnWidth,
  });
}
