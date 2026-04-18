import 'dart:convert';
import 'package:http/http.dart' as http;
import '../core/constants.dart';

class ApiService {
  static Future<bool> hasActiveIncident() async {
  try {
    final res = await http.get(
      Uri.parse("${AppConstants.baseUrl}/api/v1/deadman-switch/incidents/active"),
    );

    if (res.statusCode == 200) {
      final data = jsonDecode(res.body);
      return (data["incidents"] as List).isNotEmpty;
    }
  } catch (_) {}

  return false;
}
}
