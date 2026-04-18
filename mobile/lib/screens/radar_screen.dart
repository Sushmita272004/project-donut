import 'dart:async';
import 'package:flutter/material.dart';
import '../services/device_service.dart';

class RadarScreen extends StatefulWidget {
  @override
  _RadarScreenState createState() => _RadarScreenState();
}

class _RadarScreenState extends State<RadarScreen> {
  List devices = [];
  Timer? timer;

  @override
  void initState() {
    super.initState();
    fetchDevices();

    // 🔥 AUTO REFRESH every 3 sec
    timer = Timer.periodic(Duration(seconds: 3), (_) {
      fetchDevices();
    });
  }

  Future<void> fetchDevices() async {
    try {
      final data = await getDevices();
      setState(() {
        devices = data;
      });
    } catch (e) {
      print("Radar error: $e");
    }
  }

  @override
  void dispose() {
    timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: devices.isEmpty
          ? Center(child: Text("No devices found", style: TextStyle(color: Colors.white)))
          : ListView.builder(
              itemCount: devices.length,
              itemBuilder: (context, index) {
                final d = devices[index];

                return ListTile(
                  title: Text(
                    d["device_id"] ?? "Unknown",
                    style: TextStyle(color: Colors.yellow),
                  ),
                  subtitle: Text(
                    "Lat: ${d["lat"]}, Lng: ${d["lng"]}",
                    style: TextStyle(color: Colors.white),
                  ),
                );
              },
            ),
    );
  }
}