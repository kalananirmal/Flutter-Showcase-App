import 'package:flutter/material.dart';
import 'package:flutter_showcase/utils/utils.dart';

/// A widget that displays the app logo.
///
/// The [AppLogo] widget takes in an [aspectRatio] parameter to control the aspect ratio of the logo.
/// It renders an [AspectRatio] widget with the specified aspect ratio, containing a [Placeholder] widget
/// with a padding of 8 pixels and a child [Text] widget displaying the text 'Logo goes here'.
class AppLogo extends StatelessWidget {
  const AppLogo({
    required this.aspectRatio,
    this.assetsPath,
    super.key,
  });
  final double aspectRatio;

  /// The path to the image asset.
  /// Should be a relative path from the assets/images folder.
  final String? assetsPath;

  @override
  Widget build(BuildContext context) {
    return AspectRatio(
      aspectRatio: aspectRatio,
      child: Hero(
        tag: 'app-logo',
        child: AppImageUtils.instance.buildImageWidget(
          assetsPath: assetsPath ?? AppImages.appLogoTem,
          fit: BoxFit.contain,
        ),
      ),
    );
  }
}
