// class User {
//   int id;
//   String name;
//   String email;
//   String? emailVerifiedAt; // Nullable field
//   String role;
//   String status;
//   // String token;
//   //String judgeTyoe;

//   User({
//     required this.id,
//     required this.name,
//     required this.email,
//     // required this.token,
//     this.emailVerifiedAt,
//     required this.role,
//     required this.status,
//    // required this.judgeTyoe,
//   });

//   // Named constructor for creating User from JSON
//   factory User.fromJson(Map<String, dynamic> json) {
//     return User(
//       id: json['id'],
//       // token: json['token'],
//       name: json['name'],
//       email: json['email'],
//       emailVerifiedAt: json['email_verified_at'],
//       role: json['role'],
//       status: json['status'],
//       // judgeTyoe: json['judgeType'],
//     );
//   }
// }


class User {    // (profile for api)
  String id;
  String name;
  String email;
  String? emailVerifiedAt; // Nullable field
  String role;
  String status;

  User({
    required this.id,
    required this.name,
    required this.email,
    this.emailVerifiedAt,
    required this.role,
    required this.status,
  });

  // Named constructor for creating User from JSON
  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['id'].toString(),  // Ensure the ID is always a string
      name: json['name'],
      email: json['email'],
      emailVerifiedAt: json['email_verified_at'],
      role: json['role'].toString(),  // Ensure role is always a string
      status: json['status'].toString(),  // Ensure status is always a string
    );
  }
}
