import 'package:equatable/equatable.dart';
import 'package:safahat/core/state/state_value.dart';
import 'package:safahat/features/auth/domain/entities/user.dart';
export 'package:safahat/core/state/state_value.dart';

class AuthState extends Equatable {
  const AuthState({
    this.loginState = StateValue.init,
    this.loginMessage = '',
    this.registerState = StateValue.init,
    this.registerMessage = '',
    this.logoutState = StateValue.init,
    this.logoutMessage = '',
    this.user,
    this.otpState = StateValue.init,
    this.resendState = StateValue.init,
    this.otpMessage = '',
  });

  final StateValue loginState;
  final String loginMessage;

  final StateValue registerState;
  final String registerMessage;

  final StateValue logoutState;
  final String logoutMessage;

  final StateValue otpState;
  final StateValue resendState;
  final String otpMessage;
  final User? user;

  AuthState copyWith({
    StateValue? loginState,
    String? loginMessage,
    StateValue? registerState,
    String? registerMessage,
    StateValue? logoutState,
    String? logoutMessage,
    User? user,
    StateValue? otpState,
    StateValue? resendState,
    String? otpMessage,
  }) {
    return AuthState(
      loginState: loginState ?? this.loginState,
      loginMessage: loginMessage ?? this.loginMessage,
      registerState: registerState ?? this.registerState,
      registerMessage: registerMessage ?? this.registerMessage,
      logoutState: logoutState ?? this.logoutState,
      logoutMessage: logoutMessage ?? this.logoutMessage,
      user: user ?? this.user,
      otpState: otpState ?? this.otpState,
      resendState: resendState ?? this.resendState,
      otpMessage: otpMessage ?? this.otpMessage,
    );
  }

  @override
  List<Object?> get props => [
    loginState,
    loginMessage,
    registerState,
    registerMessage,
    logoutState,
    logoutMessage,
    user,
    otpState,
    resendState,
    otpMessage,
  ];
}