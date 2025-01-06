import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:simfonia_hcis/common/constants/assets.dart';
import 'package:simfonia_hcis/common/constants/routes_keys.dart';
import 'package:simfonia_hcis/modules/main/screens/tabs/home/models/home_menu_button_model.dart';
import 'package:simfonia_hcis/styles/m_colors.dart';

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
      MColors.blueIHC.l5,
      MColors.blueIHC.l6,
    ],
    onTap: () => Get.toNamed(RouteKeys().dispensation),
  ),
  // GANTI SHIFT
  HomeMenuButtonModel(
    title: 'Ganti Shift',
    iconPath: Assets.menuGantiShift,
    colorGradients: [
      MColors.greenIHC.l4,
      MColors.greenIHC.l6,
    ],
    onTap: () => Get.toNamed(RouteKeys().errorComingSoon),
  ),
  // LEMBUR
  HomeMenuButtonModel(
    title: 'Lembur',
    iconPath: Assets.menuLembur,
    colorGradients: [
      const Color(0xFFF783AC),
      const Color(0xFFD6336C),
    ],
    // onTap: () => Get.toNamed(RouteKeys().errorComingSoon),
    onTap: () => Get.toNamed(RouteKeys().overtime),
  ),
  // DINAS LUAR
  HomeMenuButtonModel(
    title: 'Lupa Absensi',
    iconPath: Assets.menuLupaAbsen,
    colorGradients: [
      MColors.indigo.l5,
      MColors.indigo.l6,
    ],
    onTap: () => Get.toNamed(RouteKeys().forgotAttendMenu),
  ),
  // CUTI
  HomeMenuButtonModel(
    title: 'Cuti',
    iconPath: Assets.menuCuti,
    colorGradients: [
      MColors.yellow.l5,
      MColors.yellow.l6,
    ],
    onTap: () => Get.toNamed(RouteKeys().leave),
  ),
  // LAINNYA
  HomeMenuButtonModel(
    title: 'Lainnya',
    iconPath: Assets.menuLainnya,
    colorGradients: [
      MColors.teal.l5,
      MColors.teal.l6,
    ],
    onTap: () => Get.toNamed(RouteKeys().errorComingSoon),
  ),
];
