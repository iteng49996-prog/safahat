import 'package:flutter/material.dart';
import 'package:safahat/core/resources/colors_and_styles.dart';

class SplashSlide extends StatelessWidget {
  final String imagePath;
  final Gradient? gradient;
  final Color textColor;

  const SplashSlide({
    super.key,
    required this.imagePath,
    this.gradient,
    this.textColor = appPrimaryColor600,
  });

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);
    return Container(
      width: size.width,
      height: size.height,
      decoration: BoxDecoration(
        color: gradient == null ? Colors.white : null,
        gradient: gradient,
      ),
      alignment: Alignment.center,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Image.asset(imagePath, width: 280),
          Text(
            'صفحات',
            style: mainTextStyle.copyWith(fontSize: 44, color: textColor),
          ),
          const SizedBox(height: 8),
          Text(
            'استعر كتابك بسهولة',
            style: smallTextStyle.copyWith(color: textColor.withAlpha(204)),
          ),
        ],
      ),
    );
  }
}