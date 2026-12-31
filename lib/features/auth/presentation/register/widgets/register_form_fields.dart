import 'package:safahat/core/localization/tr.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter/services.dart';
import 'package:safahat/features/auth/presentation/register/widgets/phone_code_suffix.dart';
import '../../../../../core/validatiors/password_validator.dart';
import '../../../../../core/widget/app_text_field.dart';

class RegisterFormFields extends StatelessWidget {
  final TextEditingController nameController;
  final TextEditingController phoneController;
  final TextEditingController passwordController;
  final TextEditingController confirmController;
  final String? Function(String?) nameValidator;
  final String? Function(String?) phoneValidator;
  final String? Function(String?) confirmValidator;

  const RegisterFormFields({
    super.key,
    required this.nameController,
    required this.phoneController,
    required this.passwordController,
    required this.confirmController,
    required this.nameValidator,
    required this.phoneValidator,
    required this.confirmValidator,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        AppTextField(
          label: tr.fullName,
          hint: tr.nameHint,
          controller: nameController,
          validator: nameValidator,
        ),
        SizedBox(height: 5.h),
        AppTextField(
          label: tr.phoneLabel,
          hint: '9XX XXX XXX',
          controller: phoneController,
          keyboardType: TextInputType.phone,
          inputFormatters: [
            FilteringTextInputFormatter.digitsOnly,
            LengthLimitingTextInputFormatter(10),
          ],
          validator: phoneValidator,
          suffix: const PhoneCodeSuffix(),
        ),
        SizedBox(height: 5.h),
        AppTextField(
          label: tr.passwordLabel,
          hint: '••••••••',
          controller: passwordController,
          isPassword: true,
          validator: validatePassword,
        ),
        SizedBox(height: 5.h),
        AppTextField(
          label: tr.confirmPasswordLabel,
          hint: '••••••••',
          controller: confirmController,
          isPassword: true,
          textInputAction: TextInputAction.done,
          validator: confirmValidator,
        ),
      ],
    );
  }
}