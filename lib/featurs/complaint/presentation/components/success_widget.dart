import 'package:flutter/cupertino.dart';
import 'package:flutter_svg/svg.dart';

class SuccessWidget extends StatelessWidget {
  const SuccessWidget({super.key, this.label, this.image});

  final String? label;
  final String? image;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        CommonAssetSvgImageWidget(
          name: image,
          imageBoxFit: BoxFit.contain,
          height: 100,
          width: 100,
        ),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 5),
          child: Text(label!),
        ),
      ],
    );
  }
}

class CommonAssetSvgImageWidget extends StatelessWidget {
  final String? name;
  final double? width;
  final double? height;
  final BoxFit? imageBoxFit;
  final Color? color;

  const CommonAssetSvgImageWidget({
    super.key,
    this.name,
    this.height,
    this.width,
    this.imageBoxFit,
    this.color,
  });

  bool get isSvg => name != null && name!.toLowerCase().endsWith('.svg');

  @override
  Widget build(BuildContext context) {
    if (name == null) {
      return const SizedBox.shrink();
    }

    return isSvg
        ? SvgPicture.asset(
            "assets/svgs/$name",
            height: height,
            width: width,
            fit: imageBoxFit ?? BoxFit.contain,
            colorFilter: color != null
                ? ColorFilter.mode(color!, BlendMode.srcIn)
                : null,
          )
        : Image.asset(
            "$name",
            height: height,
            width: width,
            fit: imageBoxFit ?? BoxFit.contain,
            colorBlendMode: color != null ? BlendMode.srcIn : null,
            color: color,
          );
  }
}
