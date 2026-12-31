import 'package:safahat/core/localization/tr.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:safahat/core/resources/colors_and_styles.dart';
import 'package:safahat/core/routing/routing.dart';
import 'package:safahat/features/auth/presentation/login/widgets/login_form_fields.dart';
import 'package:safahat/features/auth/presentation/widgets/auth_header.dart';
import 'package:safahat/features/auth/presentation/widgets/auth_redirect_link.dart';
import '../../../../../core/validatiors/phone_input_helper.dart';
import '../../../../../core/widget/gradient_button.dart';
import '../../bloc/auth_cubit.dart';
import '../../bloc/auth_states.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _phoneController = TextEditingController();
  final _passwordController = TextEditingController();

  @override
  void dispose() {
    _phoneController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _submit() {
    FocusScope.of(context).unfocus();
    if (!_formKey.currentState!.validate()) return;

    context.read<AuthCubit>().login(
      phoneWithZero(_phoneController.text),
      _passwordController.text,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: Directionality.of(context),
      child: Scaffold(
        backgroundColor: AppColors.of(context).background,
        body: SafeArea(
          child: SingleChildScrollView(
            padding: EdgeInsets.fromLTRB(24.w, 8.h, 24.w, 24.h),
            child: Form(
              key: _formKey,
              child: Column(
                children: [
                  AuthHeader(
                    imagePath: 'assets/images/book.png',
                    title: tr.login,
                    subtitle: tr.loginSubtitle,
                    showBackButton: false,
                  ),
                  SizedBox(height: 28.h),
                  LoginFormFields(
                    phoneController: _phoneController,
                    passwordController: _passwordController,
                    onForgotPassword: () {

                    },
                  ),
                  SizedBox(height: 24.h),
                  BlocConsumer<AuthCubit, AuthState>(
                    listenWhen: (p, c) => p.loginState != c.loginState,
                    listener: (context, state) {
                      if (state.loginState == StateValue.loaded &&
                          state.user == null) {
                        Navigator.pushNamed(context, Routes.verifyOtpScreen,
                            arguments: phoneWithZero(_phoneController.text));
                      } else if (state.loginState == StateValue.loaded) {
                        Navigator.pushNamedAndRemoveUntil(
                            context, Routes.mainLayout, (_) => false);
                      } else if (state.loginState == StateValue.error) {
                        final msg = state.loginMessage;
                        final phone = phoneWithZero(_phoneController.text);

                        if (msg.contains('مؤكد') || msg.toLowerCase().contains('verif')) {
                          context.read<AuthCubit>().resendOtp(phone);
                          Navigator.pushNamed(context, Routes.verifyOtpScreen, arguments: phone);
                        }

                        ScaffoldMessenger.of(context)
                            .showSnackBar(SnackBar(content: Text(msg)));
                      }
                    },
                    buildWhen: (p, c) => p.loginState != c.loginState,
                    builder: (context, state) => state.loginState == StateValue.loading
                        ? const CircularProgressIndicator()
                        : GradientButton(text: tr.login, onPressed: _submit),
                  ),
                  SizedBox(height: 20.h),
                  AuthRedirectLink(
                    message: tr.noAccount,
                    actionText: tr.signUpNow,
                    onTap: () => Navigator.pushReplacementNamed(
                      context,
                      Routes.register,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}