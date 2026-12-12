class User {
  final int id;
  final String name;
  final String phone;
  final String role;

  const User({
    required this.id,
    required this.name,
    required this.phone,
    required this.role,
  });

  bool get isOwner => role == 'owner';
}
