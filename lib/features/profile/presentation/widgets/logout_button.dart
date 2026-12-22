import 'package:flutter/material.dart';
import 'package:safahat/core/resources/colors_and_styles.dart';

class LogoutButton extends StatelessWidget {
  const LogoutButton({super.key, required this.onTap,  this.isLoading = false});

  final VoidCallback onTap;
  final bool isLoading;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);
    return Material(
      color: colors.card,
      borderRadius: BorderRadius.circular(20),
      child: InkWell(
        borderRadius: BorderRadius.circular(20),
        onTap: isLoading ? null : onTap,
        child: Container(
          height: 56,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: colors.error, width: 1.5),
          ),
          child:isLoading
              ? Center(
            child: SizedBox(
              width: 22,
              height: 22,
              child: CircularProgressIndicator(
                strokeWidth: 2,
                color: colors.error,
              ),
            ),
          )
              : Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                'تسجيل الخروج',
                style: smallTextStyle.copyWith(
                  fontSize: 15,
                  fontWeight: FontWeight.w800,
                  color: colors.error,
                ),
              ),
              const SizedBox(width: 8),
              Icon(Icons.logout_rounded, color: colors.error, size: 22),
            ],
          ),
        ),
      ),
    );
  }
}