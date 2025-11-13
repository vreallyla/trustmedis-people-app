import 'package:flutter/material.dart';
import 'package:trustmedis_careezy/common/utils/log.dart';
import 'package:skeletonizer/skeletonizer.dart';
import 'package:webview_flutter/webview_flutter.dart';

class WebView extends StatelessWidget {
  const WebView({
    super.key,
    required this.url,
    this.onProgress,
    this.onNavigationRequest,
  });

  final String url;
  final void Function(int progress)? onProgress;
  final NavigationDecision Function(NavigationRequest request)?
      onNavigationRequest;

  @override
  Widget build(BuildContext context) {
    WebViewController controller() => WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..setBackgroundColor(const Color(0x00000000))
      ..setNavigationDelegate(
        NavigationDelegate(
          onProgress: (int progress) {
            Logger().info(progress);
            if (onProgress != null) onProgress!(progress);
          },
          onPageStarted: (String url) {},
          onPageFinished: (String url) {},
          onWebResourceError: (WebResourceError error) {},
          onNavigationRequest: (NavigationRequest request) {
            if (onProgress != null) return onNavigationRequest!(request);
            // return NavigationDecision.prevent;
            // if (request.url.startsWith('https://www.youtube.com/')) {
            return NavigationDecision.prevent;
            // }
            // return NavigationDecision.navigate;
          },
        ),
      )
      ..loadRequest(Uri.parse(url));

    return Skeleton.replace(
      child: WebViewWidget(
        controller: controller(),
      ),
    );
  }
}
