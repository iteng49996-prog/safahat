import 'package:flutter/material.dart';
import 'package:safahat/core/resources/colors_and_styles.dart';

class PhoneCodeSuffix extends StatelessWidget {
  const PhoneCodeSuffix({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10),
      child: Directionality(
        textDirection: TextDirection.ltr,
        child: Center(
          widthFactor: 1,
          child: Text(
            '+963',
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w700,
              color: AppColors.of(context).textPrimary,
            ),
          ),
        ),
      ),
    );
  }
}