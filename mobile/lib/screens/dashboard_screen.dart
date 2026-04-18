import 'dart:async';
import 'package:flutter/material.dart';
import '../services/api_service.dart';
import '../services/mesh_service.dart';
import '../widgets/sos_button.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  final mesh = MeshService();
  bool started = false;

  @override
  void initState() {
  super.initState();

  Timer.periodic(Duration(seconds: 5), (timer) async {
    bool hasIncident = await ApiService.hasActiveIncident();

    if (hasIncident && !started) {
      started = true;

      print("INCIDENT DETECTED → STARTING MESH");

      mesh.startMesh(); // 🔥 PS3 starts here
    }
  });
}

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: SOSButton(
          onPress: () => debugPrint("SOS Triggered"),
        ),
      ),
    );
  }
}