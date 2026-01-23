import 'package:flutter/material.dart';
import 'package:trustmedis_careezy/common/utils/log.dart';
import 'package:skeletonizer/skeletonizer.dart';
import 'package:webview_flutter/webview_flutter.dart';

class WebView extends StatefulWidget {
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
  State<WebView> createState() => _WebViewState();
}

class _WebViewState extends State<WebView> {
  late final WebViewController _controller;

  @override
  void initState() {
    super.initState();
    _controller = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..setBackgroundColor(const Color(0x00000000))
      ..setNavigationDelegate(
        NavigationDelegate(
          onProgress: (int progress) {
            Logger().info(progress);
            if (widget.onProgress != null) widget.onProgress!(progress);
          },
          onPageStarted: (String url) {},
          onPageFinished: (String url) {},
          onWebResourceError: (WebResourceError error) {},
          onNavigationRequest: (NavigationRequest request) {
            if (widget.onNavigationRequest != null) {
              return widget.onNavigationRequest!(request);
            }
            return NavigationDecision.navigate;
          },
        ),
      )
      ..loadRequest(Uri.parse(widget.url));
  }

  @override
  Widget build(BuildContext context) {
    return Skeleton.replace(
      child: WebViewWidget(
        controller: _controller,
      ),
    );
  }
}
