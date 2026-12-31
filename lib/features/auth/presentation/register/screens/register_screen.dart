import 'package:safahat/core/localization/tr.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:safahat/core/resources/colors_and_styles.dart';
import 'package:safahat/core/routing/routing.dart';
import 'package:safahat/features/auth/presentation/register/widgets/register_form_fields.dart';
import 'package:safahat/features/auth/presentation/widgets/auth_header.dart';
import 'package:safahat/features/auth/presentation/widgets/auth_redirect_link.dart';
import '../../../../../core/validatiors/phone_input_helper.dart';
import '../../../../../core/widget/gradient_button.dart';
import '../../bloc/auth_cubit.dart';
import '../../bloc/auth_states.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _phoneController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmController = TextEditingController();

  @override
  void dispose() {
    _nameController.dispose();
    _phoneController.dispose();
    _passwordController.dispose();
    _confirmController.dispose();
    super.dispose();
  }

  String? _validateName(String? v) {
    if (v == null || v.trim().length < 2) return tr.enterFullName;
    return null;
  }

  String? _validateConfirm(String? v) {
    if (v == null || v.isEmpty) return tr.pleaseConfirmPassword;
    if (v != _passwordController.text) return tr.passwordsMismatch;
    return null;
  }

  void _submit() {
    FocusScope.of(context).unfocus();
    if (!_formKey.currentState!.validate()) return;

    context.read<AuthCubit>().register(
      name: _nameController.text.trim(),
      phone: phoneWithZero(_phoneController.text),
      password: _passwordController.text,
      passwordConfirmation: _confirmController.text,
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
                    title: tr.createAccount,
                    subtitle: tr.registerSubtitle,
                  ),
                  SizedBox(height: 28.h),
                  RegisterFormFields(
                    nameController: _nameController,
                    phoneController: _phoneController,
                    passwordController: _passwordController,
                    confirmController: _confirmController,
                    nameValidator: _validateName,
                    phoneValidator: validatePhoneInput,
                    confirmValidator: _validateConfirm,
                  ),
                  SizedBox(height: 24.h),
                  BlocConsumer<AuthCubit, AuthState>(
                    listenWhen: (p, c) => p.registerState != c.registerState,
                    listener: (context, state) {
                      if (state.registerState == StateValue.loaded &&
                          state.user == null) {
                        Navigator.pushNamed(context, Routes.verifyOtpScreen,
                            arguments: phoneWithZero(_phoneController.text));
                      } else if (state.registerState == StateValue.loaded) {
                        Navigator.pushNamedAndRemoveUntil(
                            context, Routes.mainLayout, (_) => false);
                      } else if (state.registerState == StateValue.error) {
                        ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(content: Text(state.registerMessage)));
                      }
                    },
                    buildWhen: (p, c) => p.registerState != c.registerState,
                    builder: (context, state) =>
                    state.registerState == StateValue.loading
                        ? const CircularProgressIndicator()
                        : GradientButton(
                        text: tr.createAccount, onPressed: _submit),
                  ),
                  SizedBox(height: 20.h),
                  AuthRedirectLink(
                    message: tr.haveAccount,
                    actionText: tr.login,
                    onTap: () => Navigator.pushReplacementNamed(
                      context,
                      Routes.login,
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