class AppUser {
  const AppUser({
    required this.id,
    required this.email,
    required this.fullName,
  });

  final String id;

  final String email;

  final String fullName;

  String get displayName => fullName.isEmpty ? email : fullName;
}
