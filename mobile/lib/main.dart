import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';

import 'services/emergency_listener.dart';
import 'services/device_service.dart';

import 'screens/main_screen.dart';
import 'screens/dashboard_screen.dart';
import 'screens/dashboard_screen.dart';
import 'screens/radar_screen.dart';
import 'screens/comms_screen.dart';
import 'screens/system_screen.dart';  

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();

  // 🔥 START LISTENING FOR EMERGENCY (PS2 → PS3)
  EmergencyListener.startListening();

  // 🔥 REGISTER DEVICE (for Radar screen)
  registerDevice();

  runApp(const HeroMeshApp());
}

class HeroMeshApp extends StatelessWidget {
  const HeroMeshApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "HERO Mesh",
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark(),
      home: const MainScreen(),
    );
  }
}