import 'dart:convert';
import 'package:http/http.dart' as http;
import '../core/constants.dart';

Future<List> getMessages() async {
  final res = await http.get(
    Uri.parse("${AppConstants.baseUrl}/api/v1/offline-mesh/messages"),
  );

  if (res.statusCode == 200) {
    return jsonDecode(res.body);
  } else {
    return [];
  }
}

Future<void> sendMessage(String text) async {
  await http.post(
    Uri.parse("${AppConstants.baseUrl}/api/v1/offline-mesh/sync-message"),
    headers: {"Content-Type": "application/json"},
    body: jsonEncode({
      "id": DateTime.now().toString(),
      "content": text,
      "priority": "normal",
      "lat": 0,
      "lng": 0,
    }),
  );
}