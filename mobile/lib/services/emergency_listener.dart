import 'dart:async';
import 'api_service.dart';
import 'mesh_service.dart';

class EmergencyListener {
  static Timer? _timer;

  static void startListening() {
    _timer = Timer.periodic(const Duration(seconds: 5), (timer) async {
      bool active = await ApiService.hasActiveIncident();

      if (active) {
        print("Emergency detected → start mesh");
        MeshService().startMesh();
      }
    });
  }
}