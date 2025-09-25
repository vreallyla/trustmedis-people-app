import 'package:get/get.dart';
import 'package:trustmedis_careezy/common/constants/assets.dart';
import 'package:trustmedis_careezy/common/constants/routes_keys.dart';
import 'package:trustmedis_careezy/modules/main/screens/tabs/home/models/home_menu_button_model.dart';
import 'package:trustmedis_careezy/styles/m_colors.dart';

abstract class HomeVars {
  static String sCheckIn = 'NOT_CHECKOUT';
  static String sCheckOut = 'CHECKOUT';
}

final List<HomeMenuButtonModel> homeMenuOpts = [
  // DISPENSASI
  HomeMenuButtonModel(
    title: 'Dispensasi',
    iconPath: Assets.menuDispensasi,
    colorGradients: [
      MColors.grey.l1,
      MColors.grey.l1,
    ],
    onTap: () => Get.toNamed(RouteKeys().dispensation),
  ),
  // GANTI SHIFT
  HomeMenuButtonModel(
    title: 'Ganti Shift',
    iconPath: Assets.menuGantiShift,
    colorGradients: [
      MColors.grey.l1,
      MColors.grey.l1,
    ],
    onTap: () => Get.toNamed(RouteKeys().errorComingSoon),
  ),
  // LEMBUR
  HomeMenuButtonModel(
    title: 'Lembur',
    iconPath: Assets.menuLembur,
    colorGradients: [
      MColors.grey.l1,
      MColors.grey.l1,
    ],
    // onTap: () => Get.toNamed(RouteKeys().errorComingSoon),
    onTap: () => Get.toNamed(RouteKeys().overtime),
  ),
  // DINAS LUAR
  HomeMenuButtonModel(
    title: 'Lupa Absensi',
    iconPath: Assets.menuLupaAbsen,
    colorGradients: [
      MColors.grey.l1,
      MColors.grey.l1,
    ],
    onTap: () => Get.toNamed(RouteKeys().forgotAttendMenu),
  ),
  // CUTI
  HomeMenuButtonModel(
    title: 'Cuti',
    iconPath: Assets.menuCuti,
    colorGradients: [
      MColors.grey.l1,
      MColors.grey.l1,
    ],
    onTap: () => Get.toNamed(RouteKeys().leave),
  ),
  // ATTEND LOG
  HomeMenuButtonModel(
    title: 'Kehadiran',
    iconPath: Assets.menuActivityLog,
    colorGradients: [
      MColors.grey.l1,
      MColors.grey.l1,
    ],
    onTap: () => Get.toNamed(RouteKeys().activityLog),
  ),
];
