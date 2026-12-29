import 'package:bloc/bloc.dart';
import 'package:safahat/core/errors/error_code.dart';
import 'package:safahat/core/errors/remote_excpetions.dart';
import 'package:safahat/features/auth/domain/usecases/login_user.dart';
import 'package:safahat/features/auth/domain/usecases/logout_user.dart';
import 'package:safahat/features/auth/domain/usecases/register_user.dart';
import 'auth_states.dart';

class AuthCubit extends Cubit<AuthState> {
  AuthCubit({
    required LoginUser loginUser,
    required RegisterUser registerUser,
    required LogoutUser logoutUser,
  })  : _loginUser = loginUser,
        _registerUser = registerUser,
        _logoutUser = logoutUser,
        super(const AuthState());

  final LoginUser _loginUser;
  final RegisterUser _registerUser;
  final LogoutUser _logoutUser;

  String _msg(Object e) => e is RemoteExceptions
      ? e.errorMsg
      : ErrorCode.APP_ERROR.getLocalizedMessage();

  Future<void> login(String phone, String password) async {
    emit(state.copyWith(loginState: StateValue.loading));
    try {
      final user = await _loginUser(phone: phone, password: password);
      emit(state.copyWith(loginState: StateValue.loaded, user: user));
    } catch (e) {
      emit(state.copyWith(loginState: StateValue.error, loginMessage: _msg(e)));
    }
  }

  Future<void> register({
    required String name,
    required String phone,
    required String password,
    required String passwordConfirmation,
  }) async {
    emit(state.copyWith(registerState: StateValue.loading));
    try {
      final user = await _registerUser(
        name: name,
        phone: phone,
        password: password,
        passwordConfirmation: passwordConfirmation,
      );
      emit(state.copyWith(registerState: StateValue.loaded, user: user));
    } catch (e) {
      emit(state.copyWith(
          registerState: StateValue.error, registerMessage: _msg(e)));
    }
  }

  Future<void> logout() async {
    if (state.logoutState == StateValue.loading) return;
    emit(state.copyWith(logoutState: StateValue.loading));
    try {
      await _logoutUser();
      if (isClosed) return;
      emit(state.copyWith(logoutState: StateValue.loaded));
    } catch (e) {
      if (isClosed) return;
      emit(state.copyWith(
          logoutState: StateValue.error, logoutMessage: _msg(e)));
    }
  }
}