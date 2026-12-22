import 'package:flutter/material.dart';
import 'package:safahat/core/resources/colors_and_styles.dart';

class AuthHeader extends StatelessWidget {
  final String imagePath;
  final String title;
  final String subtitle;
  final bool showBackButton;

  const AuthHeader({
    super.key,
    required this.imagePath,
    required this.title,
    required this.subtitle,
    this.showBackButton = true,
  });

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);
    return Column(
      children: [
        if (showBackButton)
          Align(
            alignment: AlignmentDirectional.centerStart,
            child: IconButton(
              onPressed: () => Navigator.maybePop(context),
              icon: Icon(
                Icons.chevron_right_rounded,
                size: 32,
                color: colors.textPrimary,
              ),
            ),
          )
        else
          const SizedBox(height: 48),
        Image.asset(imagePath, height: 120),
        const SizedBox(height: 4),
        Text(
          title,
          style: mainTextStyle.copyWith(fontSize: 30, color: colors.textPrimary),
        ),
        const SizedBox(height: 3),
        Text(
          subtitle,
          style: smallTextStyle.copyWith(
            fontSize: 13,
            color: colors.textGrey,
          ),
        ),
      ],
    );
  }
}