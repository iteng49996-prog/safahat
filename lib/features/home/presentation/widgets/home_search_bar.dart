import 'package:flutter/material.dart';
import 'package:safahat/core/resources/colors_and_styles.dart';

class HomeSearchBar extends StatelessWidget {
  const HomeSearchBar({super.key, this.onChanged, this.onFilterTap});

  final ValueChanged<String>? onChanged;
  final VoidCallback? onFilterTap;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Row(
        children: [
          Expanded(child: _SearchField(onChanged: onChanged)),
          const SizedBox(width: 12),
          _FilterButton(onTap: onFilterTap),
        ],
      ),
    );
  }
}

class _SearchField extends StatelessWidget {
  const _SearchField({this.onChanged});

  final ValueChanged<String>? onChanged;

  @override
  Widget build(BuildContext context) {
    return Container(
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
          hintText: 'ابحث باسم الكتاب أو المؤلف',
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
    );
  }
}

class _FilterButton extends StatelessWidget {
  const _FilterButton({this.onTap});

  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: appSecondaryColor500,
      borderRadius: BorderRadius.circular(18),
      elevation: 4,
      shadowColor: const Color(0x66E8603C),
      child: InkWell(
        borderRadius: BorderRadius.circular(18),
        onTap: onTap,
        child: const SizedBox(
          width: 56,
          height: 56,
          child: Icon(Icons.tune_rounded, color: Colors.white, size: 26),
        ),
      ),
    );
  }
}
