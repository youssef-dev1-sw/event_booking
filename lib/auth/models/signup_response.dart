class SignupRespond {
  final String id;

  SignupRespond({
    required this.id,
  });

  factory SignupRespond.fromJson(Map<String, dynamic> json) {
    return SignupRespond(
      id: json['id'],
    );
  }
}