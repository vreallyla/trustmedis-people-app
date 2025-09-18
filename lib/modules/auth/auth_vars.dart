import 'package:trustmedis_careezy/common/constants/assets.dart';
import 'package:trustmedis_careezy/modules/auth/models/onboarding_carousel_model.dart';
import 'package:trustmedis_careezy/styles/m_colors.dart';

abstract class AuthVars {
  static List<OnboardingCarouselModel> onboardingCarousel = [
    OnboardingCarouselModel(
      title: 'Presensi Lebih Mudah',
      detail: 'Akses kehadiran masuk dan keluar jadi lebih mudah.',
      imageAsset: Assets.onboarding1,
      overlayAsset: Assets.overlayImage1,
      gradientColors: [
        MColors.primary.l7,
        MColors.primary.l9,
      ],
    ),
    OnboardingCarouselModel(
      title: 'Pengajuan Lebih Praktis',
      detail: 'Pantau cuti, lembur, atau dispensasi kapanpun dan dimanapun.',
      imageAsset: Assets.onboarding2,
      overlayAsset: Assets.overlayImage2,
      gradientColors: [
        MColors.secondary.l7,
        MColors.secondary.l9,
      ],
    ),
  ];
}
