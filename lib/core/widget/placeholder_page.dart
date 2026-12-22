import 'package:flutter/material.dart';
import 'package:safahat/core/resources/colors_and_styles.dart';

/// صفحة فاضية مؤقتة لحد ما نبني الصفحات الفعلية.
class PlaceholderPage extends StatelessWidget {
  const PlaceholderPage({super.key, required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Center(
        child: Text(
          title,
          style: mediumTextStyle.copyWith(color: AppColors.of(context).textGrey),
        ),
      ),
    );
  }
}
