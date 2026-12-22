import 'package:flutter/material.dart';
import 'package:safahat/core/resources/colors_and_styles.dart';

class ProfileMenuItem extends StatelessWidget {
  const ProfileMenuItem({
    super.key,
    required this.icon,
    required this.title,
    required this.onTap,
    this.trailingText,
  });

  final IconData icon;
  final String title;
  final VoidCallback onTap;
  final String? trailingText;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
        child: Row(
          children: [
            Container(
              width: 42,
              height: 42,
              decoration: BoxDecoration(
                color: colors.iconBackground,
                borderRadius: BorderRadius.circular(14),
              ),
              child: Icon(icon, color: colors.primary, size: 22),
            ),
            const SizedBox(width: 14),

            Expanded(
              child: Text(
                title,
                style: smallTextStyle.copyWith(
                  fontSize: 14,
                  fontWeight: FontWeight.w700,
                  color: colors.textPrimary,
                ),
              ),
            ),

            if (trailingText != null) ...[
              Text(
                trailingText!,
                style: smallTextStyle.copyWith(
                  fontSize: 12,
                  color: colors.textGrey,
                ),
              ),
              const SizedBox(width: 8),
            ],

            Icon(
              Icons.chevron_right_rounded,
              color: colors.textGrey,
              size: 22,
            ),
          ],
        ),
      ),
    );
  }
}