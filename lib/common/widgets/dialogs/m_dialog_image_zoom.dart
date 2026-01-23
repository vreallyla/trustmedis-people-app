import 'dart:io';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class MDialogImageZoom extends StatelessWidget {
  const MDialogImageZoom({super.key, required this.imageUrl});

  final String imageUrl;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: SafeArea(
        bottom: Platform.isAndroid,
        child: InkWell(
            onTap: Get.back,
            child: InteractiveViewer(
              minScale: 0.1,
              maxScale: 4.0,
              boundaryMargin: const EdgeInsets.all(double.infinity),
              constrained: false,
              child: Container(
                width: MediaQuery.of(context).size.width,
                height: MediaQuery.of(context).size.height,
                alignment: Alignment.center,
                child: CachedNetworkImage(
                  imageUrl: imageUrl,
                  width: Get.width * 0.8,
                ),
              ),
            )),
      ),
    );
  }
}
