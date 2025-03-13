import 'package:carousel_slider/carousel_slider.dart';
import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:trustmedis_careezy/common/constants/assets.dart';
import 'package:trustmedis_careezy/common/utils/error_helpers.dart';

import 'package:trustmedis_careezy/common/widgets/cards/card_plain.dart';
import 'package:trustmedis_careezy/common/widgets/cards/card_with_color_gradient.dart';
import 'package:trustmedis_careezy/common/widgets/spacing/m_spacing.dart';
import 'package:trustmedis_careezy/common/widgets/spacing/m_spacing_gap.dart';
import 'package:trustmedis_careezy/common/widgets/spacing/models/m_spacing_model.dart';
import 'package:trustmedis_careezy/common/widgets/typography/m_text.dart';
import 'package:trustmedis_careezy/common/widgets/typography/m_text_heading.dart';
import 'package:trustmedis_careezy/common/widgets/typography/models/m_text_heading_model.dart';
import 'package:trustmedis_careezy/common/widgets/typography/models/m_text_model.dart';
import 'package:trustmedis_careezy/modules/main/screens/tabs/home/home_controller.dart';
import 'package:iconify_design/iconify_design.dart';
import 'package:trustmedis_careezy/styles/m_colors.dart';
import 'package:skeletonizer/skeletonizer.dart';

class HomeAnnounceTopCard extends StatefulWidget {
  const HomeAnnounceTopCard({super.key});

  @override
  State<HomeAnnounceTopCard> createState() => _HomeAnnounceTopCardState();
}

class _HomeAnnounceTopCardState extends State<HomeAnnounceTopCard>
    with SingleTickerProviderStateMixin {
  // Get the HomeController instance
  final c = Get.find<HomeController>();

  CarouselController buttonCarouselController = CarouselController();

  // Animation controller and animation for rotation
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    // Initialize the animation controller with a duration of 250 milliseconds
    _controller = AnimationController(
      duration: const Duration(milliseconds: 250),
      vsync: this,
    );
    // Define the animation to rotate from 0 to -0.5 turns (180 degrees)
    _animation = Tween<double>(begin: 0, end: -0.5).animate(_controller);
  }

  @override
  void dispose() {
    // Dispose the animation controller to free up resources
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    List<Widget> cardList = [1, 2, 3]
        .mapIndexed(
          (index, element) => MSpacing(
            symmetric: MSpacingType.horizontal,
            level: SpacingLevel.l2,
            child: Stack(
              alignment: Alignment.topCenter,
              children: [
                // START BLUE CARD ---------------------------------------------
                Column(
                  children: [
                    // GAP
                    const SizedBox(
                      height: 36,
                    ),
                    // START INSIDE BLUE CARD ---------------------------------------------
                    CardWithColorGradient(
                      colorGradient: const [
                        Color(0xFF009BEC),
                        Color(0xFF026BBC),
                      ],
                      child: Column(
                        children: [
                          // GAP
                          const MSpacingGap(
                            level: SpacingLevel.l2,
                          ),

                          InkWell(
                            onTap: ErrorHelpers().toComingSoon,
                            child: Column(
                              children: [
                                // TITLE
                                const MTextHeading(
                                  text: 'Presensi & Lembur Periode Juli 2024',
                                  level: MTextHeadingLevel.l6,
                                  color: Colors.white,
                                ),

                                // GAP
                                const MSpacingGap(
                                  level: SpacingLevel.l1,
                                ),

                                // SUBTITLE
                                MText(
                                  text:
                                      'Jumat, ${(19 + index).toString()} Juli 2024',
                                  color: Colors.white,
                                  level: MTextLevel.xxs,
                                ),

                                // GAP
                                const MSpacingGap(
                                  level: SpacingLevel.l2,
                                ),

                                // MESSAGE
                                const CardPlain(
                                  paddingLevel: SpacingLevel.l1_5,
                                  roundLevel: SpacingLevel.l1,
                                  bgColor: Color(0xFF0198E9),
                                  borderColor: Colors.white,
                                  child: SizedBox(
                                    height: 72,
                                    child: Text(
                                      '“Sehubungan dengan berakhirnya periode penggajian bulan juli 2024 pada besok 20 juli 2024. Maka: Teman-teman dimohon mengecek sekarang di bagian keuangan“',
                                      maxLines: 4,
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontSize: 12,
                                        fontWeight: FontWeight.w500,
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                    ),
                                  ),
                                ),

                                // GAP
                                const MSpacingGap(
                                  level: SpacingLevel.l2,
                                ),
                              ],
                            ),
                          ),

                          // GestureDetector to handle tap events
                          GestureDetector(
                            // onTap: () => c.isOpenAnnouncement.value =
                            //     !c.isOpenAnnouncement.value,
                            onTap: ErrorHelpers().toComingSoon,
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                // Announcement text
                                const MText(
                                  text: 'Lihat Detil',
                                  level: MTextLevel.xs,
                                  color: Colors.white,
                                  isBold: true,
                                ),

                                // GAP
                                const MSpacingGap(
                                  level: SpacingLevel.l0_5,
                                  symmetric: MSpacingType.horizontal,
                                ),

                                // RotationTransition for the icon
                                Obx(() {
                                  if (c.isOpenAnnouncement.value) {
                                    _controller.forward();
                                  } else {
                                    _controller.reverse();
                                  }

                                  return Padding(
                                    padding: const EdgeInsets.only(bottom: 2),
                                    child: RotationTransition(
                                      turns: _animation,
                                      child: IconifyIcon(
                                        icon: 'tabler:chevron-down',
                                        size: spacingList[SpacingLevel.l2_5]!,
                                        color: Colors.white,
                                      ),
                                    ),
                                  );
                                }),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                    // END INSIDE BLUE CARD -----------------------------------------------
                  ],
                ),
                // END BLUE CARD -----------------------------------------------

                // START PHOTO ---------------------------------------------
                Container(
                  width: 60,
                  height: 60,
                  decoration: BoxDecoration(
                    border: Border.all(
                      color: Colors.white,
                      width: 4,
                    ),
                    shape: BoxShape.circle,
                    image: DecorationImage(
                      image: AssetImage(Assets.mockupAva),
                      fit: BoxFit.cover,
                    ),
                  ),
                )
                // END PHOTO -----------------------------------------------
              ],
            ),
          ),
        )
        .toList();

    return Obx(
      () => Skeleton.replace(
        replace: c.carouselLoading.value,
        replacement: Stack(
          alignment: Alignment.topCenter,
          children: [
            Padding(
              padding: const EdgeInsets.only(left: 16, right: 16, top: 32),
              child: Container(
                padding: const EdgeInsets.only(
                    left: 16, right: 16, top: 42, bottom: 16),
                decoration: BoxDecoration(
                  color: MColors.grey.l4,
                  borderRadius: BorderRadius.circular(16),
                ),
                width: double.infinity,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Bone.text(
                      words: 3,
                    ),
                    const MSpacingGap(level: SpacingLevel.l1_5),
                    const Bone.text(
                      words: 2,
                    ),
                    const MSpacingGap(level: SpacingLevel.l2),
                    Skeleton.leaf(
                      child: Container(
                        height: 132,
                        width: double.infinity,
                        decoration: BoxDecoration(
                          color: MColors.grey.l3,
                          borderRadius: BorderRadius.circular(16),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Skeleton.leaf(
              child: Container(
                width: 60,
                height: 60,
                decoration: BoxDecoration(
                  color: MColors.grey.l3,
                  shape: BoxShape.circle,
                ),
              ),
            ),
          ],
        ),
        child: CarouselSlider(
            carouselController: buttonCarouselController,
            options: CarouselOptions(
              height: 278,
              viewportFraction: 1,
              autoPlay: true,
              autoPlayInterval: const Duration(seconds: 12),
              onPageChanged: (index, _) {
                c.carouselIndex.value = index;
              },
            ),
            items: cardList),
      ),
    );
  }
}
