import 'package:safahat/core/localization/tr.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:safahat/core/resources/colors_and_styles.dart';

class ProfileHeaderSection extends StatelessWidget {
  const ProfileHeaderSection({
    super.key,
    required this.name,
    required this.phone,
    required this.onEditTap,
    this.onCameraTap,
    this.avatarUrl,
  });

  final String name;
  final String phone;
  final String? avatarUrl;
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
              width: 88.r,
              height: 88.r,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: buildGradient(
                  const [appAccentColor, Color(0xFFFFE9A8)],
                ),
                border: Border.all(color: colors.card, width: 4),
                boxShadow: [
                  BoxShadow(
                    color: const Color(0x33000000),
                    blurRadius: 10.r,
                    offset: Offset(0, 4),
                  ),
                ],
              ),
              child: avatarUrl == null
                  ? Text(
                      initial,
                      style: mainTextStyle.copyWith(fontSize: 36.sp, color: appNavyColor),
                    )
                  : ClipOval(
                      child: Image.network(
                        avatarUrl!,
                        width: 88.r,
                        height: 88.r,
                        fit: BoxFit.cover,
                        errorBuilder: (_, __, ___) =>
                            Icon(Icons.broken_image_outlined, size: 32.r),
                      ),
                    ),
            ),
            PositionedDirectional(
              bottom: 0,
              end: 0,
              child: GestureDetector(
                onTap: onCameraTap,
                child: Container(
                  width: 30.r,
                  height: 30.r,
                  decoration: BoxDecoration(
                    color: colors.accentFill,
                    shape: BoxShape.circle,
                    border: Border.all(color: colors.card, width: 2),
                  ),
                  child: Icon(
                    Icons.camera_alt_outlined,
                    color: Colors.white,
                    size: 16.r,
                  ),
                ),
              ),
            ),
          ],
        ),
        SizedBox(height: 8.h),

        Text(
          name,
          style: mainTextStyle.copyWith(fontSize: 20.sp, color: colors.textPrimary),
        ),
        SizedBox(height: 2.h),

        Text(
          phone,
          textDirection: TextDirection.ltr,
          style: smallTextStyle.copyWith(fontSize: 12.sp, color: colors.textGrey),
        ),
        SizedBox(height: 8.h),

        OutlinedButton(
          onPressed: onEditTap,
          style: OutlinedButton.styleFrom(
            foregroundColor: colors.textPrimary,
            side: BorderSide(color: colors.outline),
            padding: EdgeInsets.symmetric(horizontal: 18.w, vertical: 10.h),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(14.r),
            ),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                tr.editProfile,
                style: smallTextStyle.copyWith(
                  fontSize: 12.sp,
                  fontWeight: FontWeight.w700,
                  color: colors.textPrimary,
                ),
              ),
              SizedBox(width: 8.w),
              Icon(Icons.edit_outlined, size: 16.r),
            ],
          ),
        ),
      ],
    );
  }
}