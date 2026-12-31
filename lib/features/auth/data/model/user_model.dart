import 'package:safahat/features/auth/domain/entities/user.dart';

class UserModel extends User {
  const UserModel({
    required super.id,
    required super.name,
    required super.phone,
    required super.role,
    super.rating,
    super.avatarUrl,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['id'] as int,
      name: json['name'] as String,
      phone: json['phone'] as String,
      role: json['role'] as String? ?? 'borrower',
      // Laravel أحياناً بيرجّع الأرقام العشرية كنص
      rating: num.tryParse('${json['rating']}'),
      avatarUrl: json['avatar_url'] as String?,
    );
  }
}
