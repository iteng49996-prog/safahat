import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:safahat/core/resources/colors_and_styles.dart';

class ProfileMenuCard extends StatelessWidget {
  const ProfileMenuCard({super.key, required this.children});

  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);
    final rows = <Widget>[];
    for (var i = 0; i < children.length; i++) {
      rows.add(children[i]);
      if (i != children.length - 1) {
        rows.add(
          Divider(
            height: 1,
            indent: 16.w,
            endIndent: 16.w,
            color: colors.border,
          ),
        );
      }
    }

    return Material(
      color: colors.card,
      borderRadius: BorderRadius.circular(24.r),
      elevation: 3,
      shadowColor: const Color(0x1F242A6B),
      clipBehavior: Clip.antiAlias,
      child: Column(children: rows),
    );
  }
}