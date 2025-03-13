import 'package:trustmedis_careezy/common/constants/assets.dart';
import 'package:trustmedis_careezy/modules/auth_old/models/onboarding_carousel_model.dart';
import 'package:trustmedis_careezy/styles/m_colors.dart';

abstract class AuthVars {
  static List<OnboardingCarouselModel> onboardingCarousel = [
    OnboardingCarouselModel(
      title: 'Presensi yang Mudah',
      detail:
          'Absensi kerja yang lebih mudah dan terhubung dengan data karyawan.',
      imageAsset: Assets.onboarding1,
      overlayAsset: Assets.overlayImage1,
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
      overlayAsset: Assets.overlayImage2,
      gradientColors: [
        MColors.greenIHC.l5,
        MColors.greenIHC.l6,
      ],
    ),
  ];
}
