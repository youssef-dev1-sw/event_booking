class ProfileUser {
  final String id;
  final String full_name;
  final String role;

  ProfileUser({
    required this.id,
    required this.full_name,
    required this.role,
  });

  factory ProfileUser.fromJson(Map<String, dynamic> json) {
    return ProfileUser(
      id: json['id'],
      full_name: json['full_name'],
      role: json['role'],
    );
  }
}