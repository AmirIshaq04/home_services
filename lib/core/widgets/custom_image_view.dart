// import 'dart:io';

// import 'package:cached_network_image/cached_network_image.dart';
// import 'package:flutter/cupertino.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_svg/flutter_svg.dart';

// class ImageView extends StatelessWidget {
//   final String? imagePath;

//   final double? height;
//   final double? width;
//   final Color? color;
//   final BoxFit? fit;
//   final String placeHolder;
//   final Alignment? alignment;
//   final VoidCallback? onTap;
//   final EdgeInsetsGeometry? margin;
//   final BorderRadius? radius;
//   final BoxBorder? border;

//   const ImageView(
//     this.imagePath, {
//     super.key,
//     this.height,
//     this.width,
//     this.color,
//     this.fit,
//     this.alignment,
//     this.onTap,
//     this.radius,
//     this.margin,
//     this.border,
//     this.placeHolder = 'assets/images/main/dummy_dp.png',
//   });

//   @override
//   Widget build(BuildContext context) {
//     return alignment != null
//         ? Align(
//             alignment: alignment!,
//             child: _buildWidget(),
//           )
//         : _buildWidget();
//   }

//   Widget _buildWidget() {
//     return Padding(
//       padding: margin ?? EdgeInsets.zero,
//       child: InkWell(
//         onTap: onTap,
//         child: _buildCircleImage(),
//       ),
//     );
//   }

//   _buildCircleImage() {
//     if (radius != null) {
//       return ClipRRect(
//         borderRadius: radius ?? BorderRadius.zero,
//         child: _buildImageWithBorder(),
//       );
//     } else {
//       return _buildImageWithBorder();
//     }
//   }

//   _buildImageWithBorder() {
//     if (border != null) {
//       return Container(
//         decoration: BoxDecoration(
//           border: border,
//           borderRadius: radius,
//         ),
//         child: _buildImageView(),
//       );
//     } else {
//       return _buildImageView();
//     }
//   }

//   Widget _buildImageView() {
//     if (imagePath != null && imagePath!.isNotEmpty) {
//       switch (imagePath!.imageType) {
//         case ImageType.svg:
//           return SizedBox(
//             height: height,
//             width: width,
//             child: SvgPicture.asset(
//               imagePath!,
//               height: height,
//               width: width,
//               fit: fit ?? BoxFit.contain,
//               color: color,
//             ),
//           );
//         case ImageType.file:
//           return Image.file(
//             File(imagePath!),
//             height: height,
//             width: width,
//             fit: fit ?? BoxFit.cover,
//             color: color,
//           );
//         case ImageType.network:
//           return CachedNetworkImage(
//             height: height,
//             width: width,
//             fit: fit,
//             imageUrl: imagePath!,
//             color: color,
//             placeholder: (context, url) => SizedBox(
//               height: height ?? 60,
//               width: width ?? 60,
//               child: const Center(
//                 child: CupertinoActivityIndicator(
//                   radius: 12,
//                   color: Colors.grey,
//                 ),
//               ),
//             ),
//             errorWidget: (context, url, error) => Image.asset(
//               placeHolder,
//               height: height,
//               width: width,
//               fit: fit ?? BoxFit.cover,
//             ),
//           );
//         case ImageType.png:
//         default:
//           return Image.asset(
//             imagePath!,
//             height: height,
//             width: width,
//             fit: fit ?? BoxFit.cover,
//             color: color,
//           );
//       }
//     }
//     return Image.asset(
//       placeHolder,
//       height: height,
//       width: width,
//       fit: fit ?? BoxFit.cover,
//       color: color,
//     );
//   }

//   center() {}
// }

// extension ImageTypeExtension on String {
//   ImageType get imageType {
//     if (startsWith('http') || startsWith('https')) {
//       return ImageType.network;
//     } else if (endsWith('.svg')) {
//       return ImageType.svg;
//     } else if (startsWith('file://') || startsWith("/data/")) {
//       return ImageType.file;
//     } else {
//       return ImageType.png;
//     }
//   }
// }

// enum ImageType { svg, png, network, file, unknown }
import 'dart:io';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class ImageView extends StatelessWidget {
  final String? imagePath;
  final double? height;
  final double? width;
  final Color? color;
  final BoxFit? fit;
  final String placeHolder;
  final Alignment? alignment;
  final VoidCallback? onTap;
  final EdgeInsetsGeometry? margin;
  final BorderRadius? radius;
  final BoxBorder? border;

  const ImageView(
    this.imagePath, {
    super.key,
    this.height,
    this.width,
    this.color,
    this.fit,
    this.alignment,
    this.onTap,
    this.radius,
    this.margin,
    this.border,
    this.placeHolder = 'assets/images/main/dummy_dp.png',
  });

  @override
  Widget build(BuildContext context) {
    return alignment != null
        ? Align(
            alignment: alignment!,
            child: _buildWidget(),
          )
        : _buildWidget();
  }

  Widget _buildWidget() {
    return Padding(
      padding: margin ?? EdgeInsets.zero,
      child: InkWell(
        onTap: onTap,
        child: _buildCircleImage(),
      ),
    );
  }

  Widget _buildCircleImage() {
    if (radius != null) {
      return ClipRRect(
        borderRadius: radius!,
        child: _buildImageWithBorder(),
      );
    } else {
      return _buildImageWithBorder();
    }
  }

  Widget _buildImageWithBorder() {
    if (border != null) {
      return Container(
        decoration: BoxDecoration(
          border: border,
          borderRadius: radius,
        ),
        child: _buildImageView(),
      );
    } else {
      return _buildImageView();
    }
  }

  Widget _buildImageView() {
    final path = imagePath?.trim();

    if (path != null && path.isNotEmpty) {
      switch (path.imageType) {
        case ImageType.svg:
          return SvgPicture.asset(
            path,
            height: height,
            width: width,
            fit: fit ?? BoxFit.contain,
            color: color,
          );
        case ImageType.file:
          return Image.file(
            File(path),
            height: height,
            width: width,
            fit: fit ?? BoxFit.cover,
            color: color,
          );
        case ImageType.network:
          return CachedNetworkImage(
            imageUrl: path,
            height: height,
            width: width,
            fit: fit ?? BoxFit.cover,
            color: color,
            placeholder: (context, url) => SizedBox(
              height: height ?? 60,
              width: width ?? 60,
              child: const Center(
                child: CupertinoActivityIndicator(radius: 12),
              ),
            ),
            errorWidget: (context, url, error) => Image.asset(
              placeHolder,
              height: height,
              width: width,
              fit: fit ?? BoxFit.cover,
            ),
          );
        case ImageType.png:
        default:
          return Image.asset(
            path,
            height: height,
            width: width,
            fit: fit ?? BoxFit.cover,
            color: color,
          );
      }
    }

    return Image.asset(
      placeHolder,
      height: height,
      width: width,
      fit: fit ?? BoxFit.cover,
      color: color,
    );
  }

  center() {}
}

extension ImageTypeExtension on String {
  ImageType get imageType {
    if (startsWith('http') || startsWith('https')) {
      return ImageType.network;
    } else if (endsWith('.svg')) {
      return ImageType.svg;
    } else if (startsWith('file://') || startsWith('/data/')) {
      return ImageType.file;
    } else {
      return ImageType.png;
    }
  }
}

enum ImageType { svg, png, network, file, unknown }
