import 'package:flutter/material.dart';

class SystemScreen extends StatelessWidget {
  const SystemScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: const Center(
        child: Text(
          "SYSTEM / FIRST AID",
          style: TextStyle(color: Colors.green, fontSize: 20),
        ),
      ),
    );
  }
}