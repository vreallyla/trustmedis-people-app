import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:trustmedis_careezy/common/widgets/spacing/models/m_spacing_model.dart';
import 'package:trustmedis_careezy/styles/m_colors.dart';

class ImageNetwork extends StatelessWidget {
  const ImageNetwork({
    super.key,
    required this.imageUrl,
    this.width = 32,
    this.height = 32,
    this.isRounded = false,
    this.isHalfRounded = false,
    this.fit,
    this.errorWidget,
  });

  final bool isRounded;
  final bool isHalfRounded;
  final double width;
  final double height;
  final String imageUrl;
  final BoxFit? fit;
  final Widget? errorWidget;

  @override
  Widget build(BuildContext context) {
    return fit == null
        ? CachedNetworkImage(
            fit: fit,
            imageUrl: imageUrl,
            imageBuilder: (context, imageProvider) => Container(
              width: width,
              height: height,
              decoration: BoxDecoration(
                color: MColors.grey.l0,
                borderRadius: BorderRadius.all(Radius.circular(isHalfRounded
                    ? (width / 5)
                    : isRounded
                        ? (width * 2)
                        : 0)),
                image: DecorationImage(
                  image: imageProvider,
                  fit: BoxFit.cover,
                ),
              ),
            ),
            placeholder: (context, url) => const CircularProgressIndicator(),
            errorWidget: (context, url, error) =>
                errorWidget ??
                Container(
                  alignment: Alignment.center,
                  height: spacingList[SpacingLevel.l4]!,
                  width: spacingList[SpacingLevel.l4]!,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(100.0),
                    color: MColors.grey.l1,
                  ),
                  child: Icon(
                    Icons.error,
                    color: MColors.grey.l7,
                  ),
                ),
          )
        : CachedNetworkImage(
            fit: fit,
            imageUrl: imageUrl,
            imageBuilder: (context, imageProvider) => Container(
              decoration: BoxDecoration(
                color: MColors.grey.l0,
                borderRadius: BorderRadius.all(
                    Radius.circular(isRounded ? (width * 2) : 0)),
                image: DecorationImage(
                  image: imageProvider,
                  fit: BoxFit.cover,
                ),
              ),
            ),
            placeholder: (context, url) => const CircularProgressIndicator(),
            errorWidget: (context, url, error) =>
                errorWidget ??
                Container(
                  alignment: Alignment.center,
                  height: spacingList[SpacingLevel.l4]!,
                  width: spacingList[SpacingLevel.l4]!,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(100.0),
                    color: MColors.grey.l9,
                  ),
                  child: const Icon(Icons.error),
                ),
          );
  }
}
