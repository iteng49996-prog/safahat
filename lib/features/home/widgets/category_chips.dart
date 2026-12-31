import '../domain/entities/book_category.dart';
import '../utils/category_label.dart';
import 'package:safahat/core/localization/tr.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:safahat/core/resources/colors_and_styles.dart';

class CategoryChips extends StatelessWidget {
  const CategoryChips({
    super.key,
    required this.categories,
    required this.selectedId,
    required this.onSelected,
  });

  final List<BookCategory> categories;

  final int? selectedId;
  final ValueChanged<int?> onSelected;

  static const _palettes = [
    _ChipPalette(bg: Color(0xFFFFE9EF), fg: Color(0xFFD9577A)),
    _ChipPalette(bg: Color(0xFFE3F6F0), fg: Color(0xFF1E9E6A)),
    _ChipPalette(bg: Color(0xFFFFF4D6), fg: Color(0xFFB98A00)),
    _ChipPalette(bg: Color(0xFFEAE7F8), fg: appPrimaryColor500),
  ];

  static const _darkPalettes = [
    _ChipPalette(bg: Color(0xFF3D2436), fg: Color(0xFFFF93B0)),
    _ChipPalette(bg: Color(0xFF163A32), fg: Color(0xFF4FD1A0)),
    _ChipPalette(bg: Color(0xFF3A3122), fg: Color(0xFFFFC857)),
    _ChipPalette(bg: Color(0xFF2A2D52), fg: Color(0xFFB1ADFF)),
  ];

  static const _icons = <String, IconData>{
    'روايات': Icons.auto_stories_rounded,
    'علوم': Icons.science_outlined,
    'تاريخ': Icons.hourglass_bottom_rounded,
    'تطوير الذات': Icons.trending_up_rounded,
    'برمجة': Icons.code_rounded,
  };

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final palettes = isDark ? _darkPalettes : _palettes;

    return SizedBox(
      height: 46.h,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: EdgeInsets.symmetric(horizontal: 20.w),
        itemCount: categories.length + 1,
        separatorBuilder: (_, __) => SizedBox(width: 10.w),
        itemBuilder: (context, index) {
          if (index == 0) {
            return _CategoryChip(
              label: tr.all,
              icon: Icons.auto_awesome,
              palette: palettes.last,
              selected: selectedId == null,
              onTap: () => onSelected(null),
            );
          }
          final category = categories[index - 1];
          return _CategoryChip(
            label: categoryLabel(category.name),
            icon: _icons[category.name] ?? Icons.menu_book_rounded,
            palette: palettes[(index - 1) % palettes.length],
            selected: selectedId == category.id,
            onTap: () => onSelected(category.id),
          );
        },
      ),
    );
  }
}

class _ChipPalette {
  final Color bg;
  final Color fg;

  const _ChipPalette({required this.bg, required this.fg});
}

class _CategoryChip extends StatelessWidget {
  const _CategoryChip({
    required this.label,
    required this.icon,
    required this.palette,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final IconData icon;
  final _ChipPalette palette;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final foreground = selected ? Colors.white : palette.fg;

    return Material(
      color: selected ? AppColors.of(context).accentFill : palette.bg,
      borderRadius: BorderRadius.circular(16.r),
      elevation: selected ? 4 : 0,
      shadowColor: const Color(0x661B1F5A),
      child: InkWell(
        borderRadius: BorderRadius.circular(16.r),
        onTap: onTap,
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.w),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(icon, size: 16.r, color: foreground),
              SizedBox(width: 6.w),
              Text(
                label,
                style: smallTextStyle.copyWith(
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w600,
                  color: foreground,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
