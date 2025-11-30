class Campaign {
  String title;
  String type;
  String venue;
  String time;
  String banner;
  String id;
  String date;

  Campaign({
    required this.title,
    required this.type,
    required this.venue,
    required this.time,
    required this.banner,
    required this.id,
    required this.date,
  });

  factory Campaign.fromJson(Map<String, dynamic> json) {
    return Campaign(
      id: json['id'].toString(),
      title: json['title'].toString(),
      type: json['type'].toString(),
      venue: json['venue'].toString(),
      time: json['time'].toString(),
      date: json['date'].toString(),
      banner: json['banner'].toString(),
    );
  }
}
