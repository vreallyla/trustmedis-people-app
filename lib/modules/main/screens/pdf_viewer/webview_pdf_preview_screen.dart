import 'dart:io';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:open_file/open_file.dart';
import 'package:path_provider/path_provider.dart';
import 'package:trustmedis_careezy/common/controllers/loading_controller.dart';
import 'package:trustmedis_careezy/common/models/dialog_message_model.dart';
import 'package:trustmedis_careezy/common/utils/dialog_helpers.dart';
import 'package:trustmedis_careezy/common/utils/log.dart';
import 'package:trustmedis_careezy/common/widgets/buttons/button_primary.dart';
import 'package:trustmedis_careezy/common/widgets/layouts/scafold_transaction.dart';
import 'package:trustmedis_careezy/styles/m_colors.dart';
import 'package:webview_flutter/webview_flutter.dart';
import 'package:dio/dio.dart';

class WebviewPdfPreviewScreen extends StatefulWidget {
  const WebviewPdfPreviewScreen({
    super.key,
  });

  @override
  State<WebviewPdfPreviewScreen> createState() =>
      _WebviewPdfPreviewScreenState();
}

class _WebviewPdfPreviewScreenState extends State<WebviewPdfPreviewScreen> {
  late final WebViewController _controller;

  final String title =
      Get.arguments['title'] is String ? Get.arguments['title'] : 'Preview PDF';
  final String previewUrl =
      Get.arguments['previewUrl'] is String ? Get.arguments['previewUrl'] : '';
  final String? downloadUrl = Get.arguments['downloadUrl'] is String
      ? Get.arguments['downloadUrl']
      : null;

  final loadingC = Get.find<LoadingController>();

  bool isAvail = false;
  bool isLoading = true;

  @override
  void initState() {
    super.initState();

    // Debug: Print URL yang akan dimuat
    final fullUrl =
        'https://docs.google.com/gview?embedded=true&zoom=fit&url=${Uri.encodeComponent(previewUrl)}';
    Logger().info('Loading WebView with URL: $fullUrl');
    Logger().info('Original PDF URL: $previewUrl');

    // Defer loading dialog until after the first frame is built
    WidgetsBinding.instance.addPostFrameCallback((_) {
      loadingC.globalTrue();
    });

    isAvail = true;

    _controller = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..setNavigationDelegate(NavigationDelegate(
        onPageStarted: (url) {
          Logger().info('Page started loading: $url');
          setState(() {
            isLoading = true;
          });
        },
        onPageFinished: (url) {
          Logger().info('Page finished loading: $url');
          _removeGoogleDocsButton();
          setState(() {
            isLoading = false;
          });
          loadingC.globalFalse();
        },
        onNavigationRequest: (NavigationRequest request) {
          Logger().info('Navigation request: ${request.url}');
          return NavigationDecision.prevent;
        },
        onWebResourceError: (WebResourceError error) {
          Logger().info(
              'WebView error: ${error.description} - Type: ${error.errorType}');
          final exceptions = [
            WebResourceErrorType.connect,
            WebResourceErrorType.redirectLoop,
            WebResourceErrorType.timeout
          ];

          setState(() {
            isAvail = false;
            isLoading = false;
          });

          loadingC.globalFalse();

          if (exceptions.contains(error.errorType)) {
            DialogHelpers().run(DialogMessageModel(
              message: (error.description),
              typeMsg: DialogMessageType.error,
              title: 'Error',
              canClose: true,
              iconSvgPath: 'assets/icons/error.svg',
              buttonChild: const Text('Tutup'),
            ));
          }
        },
      ))
      ..loadRequest(
        Uri.parse(fullUrl),
      );
  }

  @override
  void dispose() async {
    _controller.clearCache();
    _controller.clearLocalStorage();
    super.dispose();
  }

  void _removeGoogleDocsButton() {
    _controller.runJavaScript('''
      document.querySelectorAll('body div')[0].childNodes[3].style.display='none';
    ''');
  }

  // Future<void> _onReload() async {
  // ignore: use_build_context_synchronously
  //   context.loaderOverlay.show();
  //   setState(() {
  //     isAvail = true;
  //   });
  //   _controller.reload();
  // }

  double _progress = 0.0;
  bool _isDownloading = false;

  // Menggunakan app-specific directory (tidak perlu permission)
  Future<String> _getDownloadPath() async {
    Directory directory;

    if (Platform.isAndroid) {
      // Gunakan app-specific external storage (tidak perlu permission)
      directory = (await getExternalStorageDirectory())!;
    } else if (Platform.isIOS) {
      // Untuk iOS, gunakan directory Documents
      directory = await getApplicationDocumentsDirectory();
    } else {
      directory = await getApplicationDocumentsDirectory();
    }

    return directory.path;
  }

  Future<void> _downloadFile() async {
    if (downloadUrl == null) return;

    try {
      setState(() {
        _isDownloading = true;
        _progress = 0.0;
      });

      loadingC.globalTrue();

      // Dapatkan path penyimpanan (app-specific, tidak perlu permission)
      String savePath = await _getDownloadPath();

      // Generate filename dari timestamp atau URL
      final timestamp = DateTime.now().millisecondsSinceEpoch;
      String fileName = 'document_$timestamp.pdf';
      String filePath = '$savePath/$fileName';

      // Mulai download file dengan Dio
      await Dio().download(
        downloadUrl!,
        filePath,
        onReceiveProgress: (received, total) {
          if (total != -1) {
            setState(() {
              _progress = received / total;
            });
          }
        },
      );

      setState(() {
        _isDownloading = false;
        _progress = 1.0;
      });

      // ignore: use_build_context_synchronously
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('File berhasil diunduh'),
          duration: Duration(seconds: 2),
        ),
      );

      // Buka file setelah download selesai
      await OpenFile.open(filePath);
    } catch (e) {
      setState(() {
        _isDownloading = false;
      });
      // ignore: use_build_context_synchronously
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Gagal mengunduh file: $e')),
      );
    } finally {
      loadingC.globalFalse();
    }
  }

  @override
  // ignore: use_build_context_synchronously
  Widget build(BuildContext context) {
    return ScaffoldTransaction(
      title: title,
      withScroll: false, // WebView handles its own scrolling
      noPadding: true,
      foot: downloadUrl == null
          ? null
          : Padding(
              padding: const EdgeInsets.all(16.0),
              child: _isDownloading
                  ? SizedBox(
                      height: 20,
                      width: 20,
                      child: CircularProgressIndicator(value: _progress),
                    )
                  : ButtonPrimary(
                      width: double.infinity,
                      textButton: !isAvail ? 'Dokumen tidak tersedia' : 'Unduh',
                      onPressed: !isAvail ? null : _downloadFile,
                    ),
            ),
      child: Stack(
        children: [
          WebViewWidget(
            controller: _controller,
          ),
          if (isLoading)
            Container(
              color: Colors.white,
              child: Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    CircularProgressIndicator(
                      color: MColors.primary.l5,
                    ),
                    const SizedBox(height: 16),
                    Text(
                      'Memuat dokumen...',
                      style: TextStyle(
                        color: MColors.grey.l9,
                        fontSize: 14,
                      ),
                    ),
                  ],
                ),
              ),
            ),
        ],
      ),
    );
  }
}
