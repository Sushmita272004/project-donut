import 'package:flutter/material.dart';

class SOSButton extends StatelessWidget {
  final VoidCallback onPress;

  const SOSButton({super.key, required this.onPress});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onLongPress: onPress,
      child: Container(
        height: 200,
        width: 200,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          border: Border.all(color: Colors.yellow, width: 4),
        ),
        child: const Center(
          child: Text(
            "BROADCAST SOS",
            style: TextStyle(color: Colors.yellow),
          ),
        ),
      ),
    );
  }
}
