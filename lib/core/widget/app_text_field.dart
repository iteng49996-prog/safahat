import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter/services.dart';
import 'package:safahat/core/resources/colors_and_styles.dart';

class AppTextField extends StatefulWidget {
  final String label;
  final String hint;
  final TextEditingController controller;
  final String? Function(String?)? validator;
  final bool isPassword;
  final TextInputType keyboardType;
  final TextInputAction textInputAction;
  final List<TextInputFormatter>? inputFormatters;
  final Widget? suffix;

  const AppTextField({
    super.key,
    required this.label,
    required this.hint,
    required this.controller,
    this.validator,
    this.isPassword = false,
    this.keyboardType = TextInputType.text,
    this.textInputAction = TextInputAction.next,
    this.inputFormatters,
    this.suffix,
  });

  @override
  State<AppTextField> createState() => _AppTextFieldState();
}

class _AppTextFieldState extends State<AppTextField> {
  late bool _obscure = widget.isPassword;
  bool _hasError = false;

  void _syncError(bool hasError) {
    if (_hasError == hasError) return;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) setState(() => _hasError = hasError);
    });
  }

  OutlineInputBorder _border(Color color, {double width = 1}) {
    return OutlineInputBorder(
      borderRadius: BorderRadius.circular(16.r),
      borderSide: BorderSide(color: color, width: width),
    );
  }

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          widget.label,
          style: smallTextStyle.copyWith(
            fontSize: 13.sp,
            fontWeight: FontWeight.w700,
            color: colors.textPrimary,
          ),
        ),
        SizedBox(height: 8.h),
        TextFormField(
          controller: widget.controller,
          obscureText: _obscure,
          enableSuggestions: !widget.isPassword,
          autocorrect: !widget.isPassword,
          keyboardType: widget.isPassword
              ? TextInputType.visiblePassword
              : widget.keyboardType,
          textInputAction: widget.textInputAction,
          inputFormatters: widget.inputFormatters,
          autovalidateMode: AutovalidateMode.onUserInteraction,
          style: smallTextStyle.copyWith(color: colors.textPrimary),
          validator: (v) {
            final error = widget.validator?.call(v);
            _syncError(error != null);
            return error;
          },
          decoration: InputDecoration(
            hintText: widget.hint,
            hintStyle: hintTextStyle.copyWith(
              fontSize: 14.sp,
              color: colors.textGrey.withAlpha(150),
            ),
            filled: true,
            fillColor: _hasError ? colors.errorFill : colors.card,
            contentPadding:
            EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
            suffixIcon: widget.isPassword
                ? IconButton(
              onPressed: () => setState(() => _obscure = !_obscure),
              icon: Icon(
                _obscure
                    ? Icons.visibility_outlined
                    : Icons.visibility_off_outlined,
                size: 20.r,
                color: colors.textGrey,
              ),
            )
                : widget.suffix,
            border: _border(colors.border),
            enabledBorder: _border(colors.border),
            focusedBorder: _border(colors.primary, width: 1.5),
            errorBorder: _border(colors.error),
            focusedErrorBorder: _border(colors.error, width: 1.5),
            errorStyle: smallTextStyle.copyWith(
              fontSize: 11.sp,
              color: colors.error,
            ),
          ),
        ),
      ],
    );
  }
}