import 'package:simfonia_hcis/common/constants/assets.dart';
import 'package:simfonia_hcis/modules/auth/models/onboarding_carousel_model.dart';
import 'package:simfonia_hcis/styles/m_colors.dart';

abstract class AuthVars {
  static List<OnboardingCarouselModel> onboardingCarousel = [
    OnboardingCarouselModel(
      title: 'Presensi Lebih Mudah',
      detail: 'Akses kehadiran masuk dan keluar jadi lebih mudah.',
      imageAsset: Assets.onboarding1,
      overlayAsset: Assets.overlayImage1,
      gradientColors: [
        MColors.blueIHC.l7,
        MColors.blueIHC.l9,
      ],
    ),
    OnboardingCarouselModel(
      title: 'Pengajuan Lebih Praktis',
      detail: 'Pantau cuti, lembur, atau dispensasi kapanpun dan dimanapun.',
      imageAsset: Assets.onboarding2,
      overlayAsset: Assets.overlayImage2,
      gradientColors: [
        MColors.greenIHC.l5,
        MColors.greenIHC.l6,
      ],
    ),
  ];
}
