import 'package:flutter/material.dart';
import 'package:trustmedis_careezy/common/constants/assets.dart';

class ImageRoundedCorner extends StatelessWidget {
  const ImageRoundedCorner({super.key, this.imgUrl});

  final String? imgUrl;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 38,
      height: 38,
      clipBehavior: Clip.antiAlias,
      decoration: ShapeDecoration(
        color: Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Container(
            width: 38,
            height: 38,
            decoration: BoxDecoration(
              image: imgUrl == null
                  ? DecorationImage(
                      fit: BoxFit.cover,
                      image: Image.asset(Assets.noImage).image)
                  : DecorationImage(
                      image: NetworkImage(imgUrl!),
                      fit: BoxFit.fill,
                    ),
            ),
          ),
        ],
      ),
    );
  }
}
