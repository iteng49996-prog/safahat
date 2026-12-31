import 'package:safahat/core/localization/tr.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter/services.dart';
import 'package:safahat/core/resources/colors_and_styles.dart';
import '../../../../../core/validatiors/password_validator.dart';
import '../../../../../core/validatiors/phone_input_helper.dart';
import '../../../../../core/widget/app_text_field.dart';
import '../../register/widgets/phone_code_suffix.dart';

class LoginFormFields extends StatelessWidget {
  final TextEditingController phoneController;
  final TextEditingController passwordController;
  final VoidCallback onForgotPassword;

  const LoginFormFields({
    super.key,
    required this.phoneController,
    required this.passwordController,
    required this.onForgotPassword,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        AppTextField(
          label: tr.phoneLabel,
          hint: '9XX XXX XXX',
          controller: phoneController,
          keyboardType: TextInputType.phone,
          inputFormatters: [
            FilteringTextInputFormatter.digitsOnly,
            LengthLimitingTextInputFormatter(10),
          ],
          validator: validatePhoneInput,
          suffix: const PhoneCodeSuffix(),
        ),
        SizedBox(height: 16.h),
        AppTextField(
          label: tr.passwordLabel,
          hint: '••••••••',
          controller: passwordController,
          isPassword: true,
          textInputAction: TextInputAction.done,
          validator: validatePassword,
        ),
        SizedBox(height: 12.h),
        Align(
          alignment: AlignmentDirectional.centerStart,
          child: GestureDetector(
            onTap: onForgotPassword,
            child: Text(
              tr.forgotPassword,
              style: smallTextStyle.copyWith(
                fontSize: 12.sp,
                fontWeight: FontWeight.w700,
                color: AppColors.of(context).textPrimary,
              ),
            ),
          ),
        ),
      ],
    );
  }
}