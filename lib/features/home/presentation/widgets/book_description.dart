import 'package:safahat/core/localization/tr.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:safahat/core/resources/colors_and_styles.dart';

class BookDescription extends StatefulWidget {
  const BookDescription({super.key, required this.description});

  final String description;

  @override
  State<BookDescription> createState() => _BookDescriptionState();
}

class _BookDescriptionState extends State<BookDescription> {
  bool _showFull = false;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);
    final text = widget.description.trim();
    final isLong = text.length > 110;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          text.isEmpty ? tr.noDescription : text,
          maxLines: _showFull ? null : 3,
          overflow: _showFull ? TextOverflow.visible : TextOverflow.ellipsis,
          style: smallTextStyle.copyWith(
            fontSize: 13.sp,
            height: 1.8,
            color: colors.textGrey,
          ),
        ),
        if (isLong)
          GestureDetector(
            onTap: () => setState(() => _showFull = !_showFull),
            child: Padding(
              padding: EdgeInsets.only(top: 6.h),
              child: Text(
                _showFull ? tr.showLess : tr.readMore,
                style: smallTextStyle.copyWith(
                  fontSize: 12.sp,
                  fontWeight: FontWeight.w700,
                  color: colors.primary,
                ),
              ),
            ),
          ),
      ],
    );
  }
}