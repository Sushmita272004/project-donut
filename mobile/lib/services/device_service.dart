import 'dart:convert';
import 'package:http/http.dart' as http;
import '../core/constants.dart';

Future<List> getDevices() async {
  final res = await http.get(
    Uri.parse("${AppConstants.baseUrl}/api/v1/offline-mesh/devices"),
  );

  if (res.statusCode == 200) {
    return jsonDecode(res.body);
  } else {
    return [];
  }
}