// class Player {
//   String name;
//   int age;
//   String type;
//   String id;
//   String status;
//   String gender;
//   String color;


//   Player(
//       {required this.name,
//       required this.age,
//       required this.id,
//       required this.gender,
//       required this.type,
//       required this.status,
//       required this.color});

//   factory Player.fromJson(Map<String, dynamic> json) {
//     print("Parsing player: ${json['name']}, color: ${json['color']}");
//     return Player(
//       name: json['name'].toString(),
//       id: json['id'].toString(),
//       age: json['age'],
//       gender: json['gender'],
//       type: json['type'].toString(),
//       status: json['status'].toString(),
//       color: json['color'],
//     );
//   }
// }



// class Player {
//   String name;
//   int age;
//   String type;
//   String id;
//   String status;
//   String gender;
//   String? color; // Make color nullable

//   Player({
//     required this.name,
//     required this.age,
//     required this.id,
//     required this.gender,
//     required this.type,
//     required this.status,
//     this.color, // Update constructor to accept nullable color
//   });

//   factory Player.fromJson(Map<String, dynamic> json) {
//     print("Parsing player: ${json['name']}, color: ${json['color']}");
//     return Player(
//       name: json['name'].toString(),
//       id: json['id'].toString(),
//       age: json['age'],
//       gender: json['gender'],
//       type: json['type'].toString(),
//       status: json['status'].toString(),
//       color: json['color'], // Assign color from JSON
//     );
//   }
// }


class Player {
  String name;
  int age;
  String type;
  String id;
  String status;
  String gender;
  String? color; // Make color nullable
  int round;

  Player({
    required this.name,
    required this.age,
    required this.id,
    required this.gender,
    required this.type,
    required this.status,
    this.color, // Update constructor to accept nullable color
    this.round = 0, // Initialize round
  });

  factory Player.fromJson(Map<String, dynamic> json) {
    print("Parsing player: ${json['name']}, color: ${json['color']}");
    return Player(
      name: json['name'].toString(),
      id: json['id'].toString(),
      age: json['age'],
      gender: json['gender'],
      type: json['type'].toString(),
      status: json['status'].toString(),
      color: json['color'], // Assign color from JSON
      round: json['round'] ?? 0, // Assign round from JSON, default to 0 if not present
    );
  }
}
