import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class SocialMediaLoginCard extends StatelessWidget {
  final String imgPath;
  final GestureTapCallback onTap;

  const SocialMediaLoginCard({
    super.key,
    required this.imgPath,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(onTap: onTap, child: SvgPicture.asset(imgPath));
  }
}
