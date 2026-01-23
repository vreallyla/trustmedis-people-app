import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:get/get.dart';
import 'package:trustmedis_careezy/common/utils/log.dart';
import 'package:trustmedis_careezy/common/widgets/buttons/button_primary.dart';
import 'package:trustmedis_careezy/common/widgets/forms/input_checkbox_bool.dart';
import 'package:trustmedis_careezy/common/widgets/spacing/m_spacing_gap.dart';
import 'package:trustmedis_careezy/common/widgets/typography/m_text.dart';
import 'package:trustmedis_careezy/common/widgets/typography/models/m_text_model.dart';
import 'package:trustmedis_careezy/modules/auth/tnc/tnc_controller.dart';
import 'package:trustmedis_careezy/styles/m_colors.dart';
import 'package:webview_flutter/webview_flutter.dart';

class TnCScreen extends StatelessWidget {
  const TnCScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final c = Get.put(TncController());

    final WebViewController controller = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..setNavigationDelegate(
        NavigationDelegate(
          onProgress: (int progress) {
            Logger().info('WebView is loading (progress: $progress%)');
            Logger().info('WebView is loading (progress: ${progress < 100})');
            c.isLoading.value = progress < 100;
          },
          onPageStarted: (String url) {},
          onPageFinished: (String url) {},
          onWebResourceError: (WebResourceError error) {},
        ),
      )
      ..addJavaScriptChannel(
        'TNCChannel',
        onMessageReceived: c.webviewMessage,
      )
      ..loadRequest(Uri.parse('${dotenv.env['FE_URL']}/docs/mobile/tnc'));

    return Scaffold(
      backgroundColor: MColors.blueIHC.l4,
      body: SafeArea(
        bottom: Platform.isAndroid,
        child: Container(
          color: Colors.white,
          child: Column(
            children: [
              Expanded(
                child: WebViewWidget(controller: controller),
              ),
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withAlpha((0.1 * 255).toInt()),
                      blurRadius: 10,
                      offset: const Offset(0, -4),
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    Obx(
                      () => InputCheckboxBool(
                        level: InputCheckboxBoolLevel.sm,
                        isChecked: c.isApproved.value,
                        disabled: c.isLoading.value ||
                            c.tncData.value.version == null ||
                            c.tncData.value.approvedDate == null,
                        onChanges: (val) {
                          c.isApproved.value = val;
                        },
                        child: Padding(
                          padding: const EdgeInsets.only(top: 2.0),
                          child: MText(
                            text:
                                'Saya menyetujui Persetujuan Umum Simfonia HCIS',
                            level: MTextLevel.xs,
                            maxLines: 1,
                            isElipsis: true,
                            color: c.isLoading.value ||
                                    c.tncData.value.version == null ||
                                    c.tncData.value.approvedDate == null
                                ? MColors.grey.l5
                                : null,
                          ),
                        ),
                      ),
                    ),
                    MSpacingGap(),

                    // START: BUTTON VERIFY
                    Obx(
                      () => Row(
                        children: [
                          Expanded(
                            child: ButtonPrimary(
                              isDisabled: c.isLoading.value ||
                                  !c.isApproved.value ||
                                  c.tncData.value.version == null ||
                                  c.tncData.value.approvedDate == null,
                              width: double.infinity,
                              level: ButtonLevel.md,
                              textButton: 'Setuju dan Masuk',
                              onPressed: c.onSubmit,
                            ),
                          ),
                          if (!c.isLoading.value) const SizedBox(width: 16),
                          if (!c.isLoading.value)
                            Expanded(
                              child: ButtonPrimary(
                                isDisabled: c.isLoading.value,
                                width: double.infinity,
                                level: ButtonLevel.md,
                                textButton: 'Nanti Saja',
                                isSoft: true,
                                onPressed: c.onSkip,
                              ),
                            ),
                        ],
                      ),
                    ),
                    // END: BUTTON VERIFY
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
