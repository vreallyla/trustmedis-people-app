import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:trustmedis_careezy/common/widgets/spacing/m_spacing_gap.dart';
import 'package:trustmedis_careezy/common/widgets/spacing/models/m_spacing_model.dart';
import 'package:trustmedis_careezy/modules/main/screens/tabs/home/home_controller.dart';
import 'package:trustmedis_careezy/modules/main/screens/tabs/home/widget/header_background.dart';
import 'package:trustmedis_careezy/modules/main/screens/tabs/home/widget/home_head.dart';
import 'package:trustmedis_careezy/modules/main/screens/tabs/home/widget/home_menu_card.dart';
import 'package:trustmedis_careezy/styles/m_colors.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final ScrollController _scrollController = ScrollController();
  final FocusNode focusNode = FocusNode();

  @override
  void initState() {
    super.initState();
    // Scroll to the widget after a short delay to ensure the page is fully loaded
    WidgetsBinding.instance.addPostFrameCallback((_) {
      // Check if the argument 'isFocusCard' is true
      if (Get.arguments != null && Get.arguments['isFocusAttendCard'] == true) {
        _scrollToFocusNode();
      }
    });
  }

  void _scrollToFocusNode() {
    // Check if scroll controller is attached before animating
    if (!_scrollController.hasClients) {
      // If not attached, try again after a short delay
      Future.delayed(const Duration(milliseconds: 100), () {
        _scrollToFocusNode();
      });
      return;
    }

    // Check if focusNode has context before proceeding
    if (focusNode.context == null) {
      return;
    }

    try {
      // Find the position of the widget with the focus node
      final RenderBox? renderBox =
          focusNode.context!.findRenderObject() as RenderBox?;

      if (renderBox == null) return;

      final position = renderBox.localToGlobal(Offset.zero);

      // Scroll to the position of the widget
      _scrollController.animateTo(
        position.dy - 100, // Add offset to ensure visibility
        duration: const Duration(milliseconds: 500),
        curve: Curves.easeInOut,
      );

      // Request focus for the widget
      focusNode.requestFocus();
    } catch (e) {
      // Handle any potential errors silently
      if (kDebugMode) {
        print('Error scrolling to focus node: $e');
      }
    }
  }

  @override
  void dispose() {
    _scrollController.dispose();
    focusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final c = Get.put(HomeController());

    return Scaffold(
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(0.0),
        child: AppBar(
          systemOverlayStyle: SystemUiOverlayStyle(
            // Status bar color
            statusBarColor: MColors.primary.l1,
            statusBarIconBrightness: Brightness.dark,
          ),
        ),
      ),
      backgroundColor: MColors.grey.l1,
      body: SafeArea(
        child: RefreshIndicator(
          onRefresh: () async {
            await c.reload();
          },
          child: ListView.builder(
            itemCount: 1,
            controller: _scrollController,
            itemBuilder: (__, ___) => Stack(
              children: [
                const HeaderBackground(),
                Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: spacingList[SpacingLevel.l2]!,
                  ),
                  child: Column(
                    children: [
                      // LOGO & NOTIF
                      HomeHead(focusNode: focusNode),

                      // GAP
                      const MSpacingGap(
                        level: SpacingLevel.l2,
                      ),

                      // MENU
                      const HomeMenuCard(),

                      // GAP
                      const MSpacingGap(
                        level: SpacingLevel.l2,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
