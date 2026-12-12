// lib/core/widgets/app_text_field.dart
import 'package:flutter/material.dart';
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

  // لتلوين خلفية الحقل بالأحمر الفاتح وقت الخطأ
  void _syncError(bool hasError) {
    if (_hasError == hasError) return;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) setState(() => _hasError = hasError);
    });
  }

  OutlineInputBorder _border(Color color, {double width = 1}) {
    return OutlineInputBorder(
      borderRadius: BorderRadius.circular(16),
      borderSide: BorderSide(color: color, width: width),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          widget.label,
          style: smallTextStyle.copyWith(
            fontSize: 13,
            fontWeight: FontWeight.w700,
            color: appNavyColor,
          ),
        ),
        const SizedBox(height: 8),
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
          style: smallTextStyle.copyWith(color: appNavyColor),
          validator: (v) {
            final error = widget.validator?.call(v);
            _syncError(error != null);
            return error;
          },
          decoration: InputDecoration(
            hintText: widget.hint,
            hintStyle: hintTextStyle.copyWith(
              fontSize: 14,
              color: appTextGreyColor.withAlpha(150),
            ),
            filled: true,
            fillColor: _hasError ? appErrorFillColor : appWhiteColor,
            contentPadding:
            const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
            suffixIcon: widget.isPassword
                ? IconButton(
              onPressed: () => setState(() => _obscure = !_obscure),
              icon: Icon(
                _obscure
                    ? Icons.visibility_outlined
                    : Icons.visibility_off_outlined,
                size: 20,
                color: appTextGreyColor,
              ),
            )
                : widget.suffix,
            border: _border(appFieldBorderColor),
            enabledBorder: _border(appFieldBorderColor),
            focusedBorder: _border(appPrimaryColor600, width: 1.5),
            errorBorder: _border(appErrorColor),
            focusedErrorBorder: _border(appErrorColor, width: 1.5),
            errorStyle: smallTextStyle.copyWith(
              fontSize: 11,
              color: appErrorColor,
            ),
          ),
        ),
      ],
    );
  }
}