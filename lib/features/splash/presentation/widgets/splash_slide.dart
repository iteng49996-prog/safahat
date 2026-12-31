import 'package:safahat/core/localization/tr.dart';
import 'package:flutter/material.dart';
import 'package:safahat/core/resources/colors_and_styles.dart';

class SplashSlide extends StatelessWidget {
  final String imagePath;
  final Gradient? gradient;
  final Color textColor;

  final bool decorated;

  const SplashSlide({
    super.key,
    required this.imagePath,
    this.gradient,
    this.textColor = appPrimaryColor600,
    this.decorated = false,
  });

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);

    final content = Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Image.asset(imagePath, width: 280),
        Text(
          tr.appName,
          style: mainTextStyle.copyWith(fontSize: 44, color: textColor),
        ),
        const SizedBox(height: 8),
        Text(
          tr.slogan,
          style: smallTextStyle.copyWith(color: textColor.withAlpha(204)),
        ),
      ],
    );

    return Container(
      width: size.width,
      height: size.height,
      decoration: BoxDecoration(
        color: gradient == null ? Colors.white : null,
        gradient: gradient,
      ),
      child: decorated
          ? Stack(
              children: [
                Positioned(
                  left: -150,
                  bottom: -150,
                  child: Container(
                    width: 300,
                    height: 300,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(color: Colors.white.withAlpha(20)),
                    ),
                  ),
                ),
                Align(
                  alignment: const Alignment(0, -0.2),
                  child: Container(
                    width: size.width * 1.2,
                    height: size.width * 1.2,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      gradient: RadialGradient(
                        colors: [
                          appAccentColor.withAlpha(46),
                          appAccentColor.withAlpha(0),
                        ],
                      ),
                    ),
                  ),
                ),
                Center(child: content),
              ],
            )
          : Center(child: content),
    );
  }
}
