class Group {
  String name;
  String type;
  String noofplayer;
  String game_status;
  String id;

  Group({
    required this.name,
    required this.id,
    required this.type,
    required this.noofplayer,
    required this.game_status,
  });

  factory Group.fromJson(Map<String, dynamic> json) {
    return Group(
      id: json['id'].toString(),
      name: json['name'].toString(),
      type: json['type'].toString(),
      noofplayer: json['noofplayer'].toString(),
      game_status: json['game_status'].toString(),
    );
  }
}
