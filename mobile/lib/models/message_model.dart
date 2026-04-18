import 'dart:convert';

class Message {
  final String id;
  final String content;
  final double lat;
  final double lng;
  final String priority;
  int hops;

  Message({
    required this.id,
    required this.content,
    required this.lat,
    required this.lng,
    required this.priority,
    this.hops = 0,
  });

  Map<String, dynamic> toMap() {
    return {
      "id": id,
      "content": content,
      "lat": lat,
      "lng": lng,
      "priority": priority,
      "hops": hops,
    };
  }

  String encode() => jsonEncode(toMap());

  static Message decode(String data) {
    final json = jsonDecode(data);
    return Message(
      id: json["id"],
      content: json["content"],
      lat: json["lat"],
      lng: json["lng"],
      priority: json["priority"],
      hops: json["hops"],
    );
  }
}