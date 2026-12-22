import 'package:flutter/material.dart';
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
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: AppColors.of(context).background,
        body: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(24, 8, 24, 24),
            child: Form(
              key: _formKey,
              child: Column(
                children: [
                  const AuthHeader(
                    imagePath: 'assets/images/book.png',
                    title: 'تسجيل الدخول',
                    subtitle: 'مرحباً بعودتك إلى مكتبتك',
                    showBackButton: false,
                  ),
                  const SizedBox(height: 28),
                  LoginFormFields(
                    phoneController: _phoneController,
                    passwordController: _passwordController,
                    onForgotPassword: () {
                      // TODO: شاشة نسيت كلمة المرور (مو مطلوبة بمتطلبات المشروع)
                    },
                  ),
                  const SizedBox(height: 24),
                  BlocConsumer<AuthCubit, AuthState>(
                    listenWhen: (p, c) => p.loginState != c.loginState,
                    listener: (context, state) {
                      if (state.loginState == StateValue.loaded) {
                        Navigator.pushNamedAndRemoveUntil(
                            context, Routes.mainLayout, (_) => false);
                      } else if (state.loginState == StateValue.error) {
                        ScaffoldMessenger.of(context)
                            .showSnackBar(SnackBar(content: Text(state.loginMessage)));
                      }
                    },
                    buildWhen: (p, c) => p.loginState != c.loginState,
                    builder: (context, state) => state.loginState == StateValue.loading
                        ? const CircularProgressIndicator()
                        : GradientButton(text: 'تسجيل الدخول', onPressed: _submit),
                  ),
                  const SizedBox(height: 20),
                  AuthRedirectLink(
                    message: 'ليس لديك حساب؟',
                    actionText: 'سجل الآن',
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