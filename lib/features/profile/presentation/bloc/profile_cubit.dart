import 'package:bloc/bloc.dart';
import 'package:safahat/core/errors/error_code.dart';
import 'package:safahat/core/errors/remote_excpetions.dart';
import 'package:safahat/core/state/state_value.dart';
import '../../data/datasources/profile_api_service.dart';

class ProfileState {
  const ProfileState([this.status = StateValue.init, this.message = '']);

  final StateValue status;
  final String message;
}

class ProfileCubit extends Cubit<ProfileState> {
  ProfileCubit(this._api) : super(const ProfileState());

  final ProfileApiService _api;

  Future<void> update({
    String? name,
    String? avatarPath,
    bool removeAvatar = false,
  }) async {
    if (state.status == StateValue.loading) return;
    emit(const ProfileState(StateValue.loading));
    try {
      await _api.update(
        name: name,
        avatarPath: avatarPath,
        removeAvatar: removeAvatar,
      );
      if (isClosed) return;
      emit(const ProfileState(StateValue.loaded));
    } catch (e) {
      if (isClosed) return;
      emit(ProfileState(
        StateValue.error,
        e is RemoteExceptions
            ? e.errorMsg
            : ErrorCode.APP_ERROR.getLocalizedMessage(),
      ));
    }
  }
}
