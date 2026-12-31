class User {
  final int id;
  final String name;
  final String phone;
  final String role;
  final num? rating;
  final String? avatarUrl;

  const User({
    required this.id,
    required this.name,
    required this.phone,
    required this.role,
    this.rating,
    this.avatarUrl,
  });

  bool get isOwner => role == 'owner';
}
