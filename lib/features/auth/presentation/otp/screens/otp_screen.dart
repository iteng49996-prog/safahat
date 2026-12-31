import 'package:safahat/core/localization/tr.dart';
import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:safahat/core/resources/colors_and_styles.dart';
import 'package:safahat/core/routing/routing.dart';
import 'package:safahat/core/widget/gradient_button.dart';
import 'package:safahat/features/auth/presentation/bloc/auth_cubit.dart';
import 'package:safahat/features/auth/presentation/bloc/auth_states.dart';
import 'package:safahat/features/auth/presentation/widgets/auth_header.dart';

class OtpScreen extends StatefulWidget {
  const OtpScreen({super.key, required this.phone});

  final String phone;

  @override
  State<OtpScreen> createState() => _OtpScreenState();
}

class _OtpScreenState extends State<OtpScreen> {
  static const _length = 6;

  static const _cooldown = 30;

  final _controller = TextEditingController();
  Timer? _timer;
  int _seconds = _cooldown;

  @override
  void initState() {
    super.initState();
    _startTimer();
  }

  void _startTimer() {
    _timer?.cancel();
    setState(() => _seconds = _cooldown);
    _timer = Timer.periodic(const Duration(seconds: 1), (t) {
      setState(() => _seconds--);
      if (_seconds == 0) t.cancel();
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    _controller.dispose();
    super.dispose();
  }

  void _verify() {
    if (_controller.text.length != _length) {
      _show(tr.enterCode(_length));
      return;
    }
    FocusScope.of(context).unfocus();
    context.read<AuthCubit>().verifyOtp(widget.phone, _controller.text);
  }

  void _show(String message) => ScaffoldMessenger.of(context)
      .showSnackBar(SnackBar(content: Text(message)));

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);

    return Directionality(
      textDirection: Directionality.of(context),
      child: Scaffold(
        backgroundColor: colors.background,
        body: SafeArea(
          child: MultiBlocListener(
            listeners: [
              BlocListener<AuthCubit, AuthState>(
                listenWhen: (p, c) => p.otpState != c.otpState,
                listener: (context, state) {
                  if (state.otpState == StateValue.loaded) {
                    Navigator.pushNamedAndRemoveUntil(
                      context,
                      state.user == null ? Routes.login : Routes.mainLayout,
                      (_) => false,
                    );
                  } else if (state.otpState == StateValue.error) {
                    _show(state.otpMessage);
                  }
                },
              ),
              BlocListener<AuthCubit, AuthState>(
                listenWhen: (p, c) => p.resendState != c.resendState,
                listener: (context, state) {
                  if (state.resendState == StateValue.loaded) {
                    _show(tr.codeSent);
                    _startTimer();
                  } else if (state.resendState == StateValue.error) {
                    _show(state.otpMessage);
                    _startTimer();
                  }
                },
              ),
            ],
            child: SingleChildScrollView(
              padding: EdgeInsets.fromLTRB(24.w, 8.h, 24.w, 24.h),
              child: Column(
                children: [
                  AuthHeader(
                    imagePath: 'assets/images/book.png',
                    title: tr.verifyTitle,
                    subtitle: tr.codeSentTo(widget.phone),
                  ),
                  SizedBox(height: 28.h),
                  TextField(
                    controller: _controller,
                    autofocus: true,
                    keyboardType: TextInputType.number,
                    textDirection: TextDirection.ltr,
                    textAlign: TextAlign.center,
                    maxLength: _length,
                    inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                    onChanged: (v) {
                      if (v.length == _length) _verify();
                    },
                    style: mainTextStyle.copyWith(
                      fontSize: 24.sp,
                      letterSpacing: 12.w,
                      color: colors.textPrimary,
                    ),
                    decoration: InputDecoration(
                      counterText: '',
                      filled: true,
                      fillColor: colors.card,
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(16.r),
                        borderSide: BorderSide(color: colors.border),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(16.r),
                        borderSide: BorderSide(color: colors.primary),
                      ),
                    ),
                  ),
                  SizedBox(height: 24.h),
                  BlocBuilder<AuthCubit, AuthState>(
                    builder: (context, state) => GradientButton(
                      text: tr.confirm,
                      isLoading: state.otpState == StateValue.loading,
                      onPressed: _verify,
                    ),
                  ),
                  SizedBox(height: 12.h),
                  BlocBuilder<AuthCubit, AuthState>(
                    builder: (context, state) => TextButton(
                      onPressed: _seconds > 0 ||
                              state.resendState == StateValue.loading
                          ? null
                          : () => context
                              .read<AuthCubit>()
                              .resendOtp(widget.phone),
                      child: Text(
                        _seconds > 0
                            ? tr.resendAfter(_seconds)
                            : tr.resendCode,
                        style: smallTextStyle.copyWith(fontSize: 14.sp),
                      ),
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
