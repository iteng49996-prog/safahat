import 'package:safahat/features/auth/data/model/user_model.dart';

class AuthResponseModel {
  final UserModel? user;
  final String? token;

  const AuthResponseModel({this.user, this.token});

  factory AuthResponseModel.fromJson(Map<String, dynamic> json) {
    return AuthResponseModel(
      user: json['user'] == null ? null : UserModel.fromJson(json['user']),
      token: json['token'] as String?,
    );
  }
}
