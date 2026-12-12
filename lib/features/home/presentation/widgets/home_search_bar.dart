import 'package:flutter/material.dart';
import 'package:safahat/core/resources/colors_and_styles.dart';

class HomeSearchBar extends StatelessWidget {
  const HomeSearchBar({super.key, this.onChanged});

  final ValueChanged<String>? onChanged;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Container(
        height: 56,
        decoration: BoxDecoration(
          color: appWhiteColor,
          borderRadius: BorderRadius.circular(18),
          boxShadow: const [
            BoxShadow(
              color: Color(0x14242A6B),
              blurRadius: 12,
              offset: Offset(0, 4),
            ),
          ],
        ),
        child: TextField(
          onChanged: onChanged,
          textInputAction: TextInputAction.search,
          style: smallTextStyle.copyWith(fontSize: 14),
          decoration: InputDecoration(
            border: InputBorder.none,
            hintText: 'ابحث باسم الكتاب أو المؤلف أو التصنيف',
            hintStyle: hintTextStyle.copyWith(
              fontSize: 14,
              color: appTextGreyColor,
            ),
            prefixIcon: const Icon(
              Icons.search_rounded,
              color: appTextGreyColor,
            ),
            contentPadding: const EdgeInsets.symmetric(vertical: 18),
          ),
        ),
      ),
    );
  }
}
