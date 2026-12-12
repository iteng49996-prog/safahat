import 'package:bloc/bloc.dart';
import 'package:safahat/core/errors/error_code.dart';
import 'package:safahat/core/errors/remote_excpetions.dart';
import 'package:safahat/core/services/api/auth_api_service.dart';
import 'auth_states.dart';

class AuthCubit extends Cubit<AuthState> {
  AuthCubit({required AuthApiService authApiService})
      : _authApiService = authApiService,
        super(const AuthState());

  final AuthApiService _authApiService;

  String _msg(Object e) => e is RemoteExceptions
      ? e.errorMsg
      : ErrorCode.APP_ERROR.getLocalizedMessage();

  Future<void> login(String phone, String password) async {
    emit(state.copyWith(loginState: StateValue.loading));
    try {
      final res =
      await _authApiService.login(phone: phone, password: password);
      emit(state.copyWith(loginState: StateValue.loaded, user: res.user));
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
      final res = await _authApiService.register(
        name: name,
        phone: phone,
        password: password,
        passwordConfirmation: passwordConfirmation,
      );
      emit(state.copyWith(registerState: StateValue.loaded, user: res.user));
    } catch (e) {
      emit(state.copyWith(
          registerState: StateValue.error, registerMessage: _msg(e)));
    }
  }

  Future<void> logout() async {
    if (state.logoutState == StateValue.loading) return;
    emit(state.copyWith(logoutState: StateValue.loading));
    try {
      await _authApiService.logout();
      if (isClosed) return;
      emit(state.copyWith(logoutState: StateValue.loaded));
    } catch (e) {
      if (isClosed) return;
      emit(state.copyWith(
          logoutState: StateValue.error, logoutMessage: _msg(e)));
    }
  }
}