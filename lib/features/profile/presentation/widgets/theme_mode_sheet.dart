import 'package:safahat/core/localization/tr.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:safahat/core/resources/colors_and_styles.dart';
import 'package:safahat/core/theme/theme_cubit.dart';

String themeModeLabel(ThemeMode mode) {
  switch (mode) {
    case ThemeMode.light:
      return tr.light;
    case ThemeMode.dark:
      return tr.dark;
    case ThemeMode.system:
      return tr.system;
  }
}

Future<void> showThemeModeSheet(BuildContext context) {
  return showModalBottomSheet(
    context: context,
    builder: (sheetContext) {
      final colors = AppColors.of(sheetContext);
      final current = context.read<ThemeCubit>().state;

      return SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            SizedBox(height: 16.h),
            Text(
              tr.appearance,
              style: mainTextStyle.copyWith(
                fontSize: 18.sp,
                color: colors.textPrimary,
              ),
            ),
            SizedBox(height: 8.h),
            for (final mode in ThemeMode.values)
              ListTile(
                title: Text(themeModeLabel(mode)),
                trailing: mode == current
                    ? Icon(Icons.check_circle, color: colors.primary)
                    : null,
                onTap: () {
                  context.read<ThemeCubit>().setMode(mode);
                  Navigator.pop(sheetContext);
                },
              ),
            SizedBox(height: 8.h),
          ],
        ),
      );
    },
  );
}