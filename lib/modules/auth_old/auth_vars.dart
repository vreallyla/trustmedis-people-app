import 'package:simfonia_hcis/common/constants/assets.dart';
import 'package:simfonia_hcis/modules/auth_old/models/onboarding_carousel_model.dart';
import 'package:simfonia_hcis/styles/m_colors.dart';

abstract class AuthVars {
  static List<OnboardingCarouselModel> onboardingCarousel = [
    OnboardingCarouselModel(
      title: 'Presensi yang Mudah',
      detail:
          'Absensi kerja yang lebih mudah dan terhubung dengan data karyawan.',
      imageAsset: Assets.onboarding1,
      overlayAsset: Assets.overlay1,
      gradientColors: [
        MColors.blueIHC.l6,
        MColors.blueIHC.l7,
      ],
    ),
    OnboardingCarouselModel(
      title: 'Pantau Pengajuan',
      detail:
          'Pantau semua pengajuan di mana saja dan kapan saja di tangan Anda.',
      imageAsset: Assets.onboarding2,
      overlayAsset: Assets.overlay2,
      gradientColors: [
        MColors.greenIHC.l5,
        MColors.greenIHC.l6,
      ],
    ),
    OnboardingCarouselModel(
      title: 'Privasi dan Aman',
      detail: 'Semua data karyawan selalu aman dan rahasia bagi karyawan.',
      imageAsset: Assets.onboarding3,
      overlayAsset: Assets.overlay3,
      gradientColors: [
        MColors.dark.l0,
        MColors.dark.l2,
      ],
    ),
  ];
}
