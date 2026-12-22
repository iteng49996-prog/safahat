import 'package:flutter/material.dart';
import 'package:safahat/core/resources/colors_and_styles.dart';

class ProfileHeaderSection extends StatelessWidget {
  const ProfileHeaderSection({
    super.key,
    required this.name,
    required this.phone,
    required this.onEditTap,
    this.onCameraTap,
  });

  final String name;
  final String phone;
  final VoidCallback onEditTap;
  final VoidCallback? onCameraTap;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);

    final initial = name.trim().isEmpty ? '؟' : name.trim()[0];

    return Column(
      children: [
        Stack(
          children: [
            Container(
              width: 88,
              height: 88,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: buildGradient(
                  const [appAccentColor, Color(0xFFFFE9A8)],
                ),
                border: Border.all(color: colors.card, width: 4),
                boxShadow: const [
                  BoxShadow(
                    color: Color(0x33000000),
                    blurRadius: 10,
                    offset: Offset(0, 4),
                  ),
                ],
              ),
              child: Text(
                initial,
                style: mainTextStyle.copyWith(fontSize: 36, color: appNavyColor),
              ),
            ),
            PositionedDirectional(
              bottom: 0,
              end: 0,
              child: GestureDetector(
                onTap: onCameraTap,
                child: Container(
                  width: 30,
                  height: 30,
                  decoration: BoxDecoration(
                    color: colors.accentFill,
                    shape: BoxShape.circle,
                    border: Border.all(color: colors.card, width: 2),
                  ),
                  child: const Icon(
                    Icons.camera_alt_outlined,
                    color: Colors.white,
                    size: 16,
                  ),
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),

        Text(
          name,
          style: mainTextStyle.copyWith(fontSize: 20, color: colors.textPrimary),
        ),
        const SizedBox(height: 2),

        Text(
          phone,
          textDirection: TextDirection.ltr,
          style: smallTextStyle.copyWith(fontSize: 12, color: colors.textGrey),
        ),
        const SizedBox(height: 8),

        OutlinedButton(
          onPressed: onEditTap,
          style: OutlinedButton.styleFrom(
            foregroundColor: colors.textPrimary,
            side: BorderSide(color: colors.outline),
            padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(14),
            ),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'تعديل الملف الشخصي',
                style: smallTextStyle.copyWith(
                  fontSize: 12,
                  fontWeight: FontWeight.w700,
                  color: colors.textPrimary,
                ),
              ),
              const SizedBox(width: 8),
              const Icon(Icons.edit_outlined, size: 16),
            ],
          ),
        ),
      ],
    );
  }
}