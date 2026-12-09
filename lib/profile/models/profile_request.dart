
class ProfileRequest {
  final String id;
  final String full_name;
  final String? role;

  ProfileRequest({
    required this.id,
    required this.full_name,
    this.role,
  });

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'full_name': full_name,
      if (role != null) 'role': role,
    };
  }
}
