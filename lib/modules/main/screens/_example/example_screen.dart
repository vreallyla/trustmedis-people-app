import 'dart:io';

import 'package:flutter/material.dart';
import 'package:trustmedis_careezy/common/utils/log.dart';
import 'package:webview_flutter/webview_flutter.dart';

class Example extends StatelessWidget {
  const Example({super.key});

  @override
  Widget build(BuildContext context) {
    WebViewController controller() => WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..setBackgroundColor(const Color(0x00000000))
      ..setNavigationDelegate(
        NavigationDelegate(
          onProgress: (int progress) {
            // Update loading bar.
            Logger().info({'onprogress', progress});
          },
          onPageStarted: (String url) {
            Logger().info({'onPageStarted', url});
          },
          onPageFinished: (String url) {
            Logger().info({'onPageFinished', url});
          },
          onWebResourceError: (WebResourceError error) {},
          onNavigationRequest: (NavigationRequest request) {
            if (request.url.startsWith('https://www.youtube.com/')) {
              return NavigationDecision.prevent;
            }
            return NavigationDecision.navigate;
          },
        ),
      )
      ..loadRequest(Uri.parse('https://flutter.dev'));

    return Scaffold(
      appBar: AppBar(title: const Text('Flutter Simple Example')),
      body: SafeArea(
          bottom: Platform.isAndroid,
          child: WebViewWidget(controller: controller())),
    );
  }
}
