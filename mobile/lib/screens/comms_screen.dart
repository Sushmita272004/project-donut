import 'dart:async';
import 'package:flutter/material.dart';
import '../services/message_service.dart';

class CommsScreen extends StatefulWidget {
  @override
  _CommsScreenState createState() => _CommsScreenState();
}

class _CommsScreenState extends State<CommsScreen> {
  List messages = [];
  Timer? timer;
  final controller = TextEditingController();

  @override
  void initState() {
    super.initState();
    fetchMessages();

    timer = Timer.periodic(Duration(seconds: 3), (_) {
      fetchMessages();
    });
  }

  Future<void> fetchMessages() async {
    final data = await getMessages();
    setState(() {
      messages = data;
    });
  }

  Future<void> send() async {
    if (controller.text.isEmpty) return;

    await sendMessage(controller.text);
    controller.clear();
    fetchMessages();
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
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              itemCount: messages.length,
              itemBuilder: (_, i) {
                final msg = messages[i];
                return ListTile(
                  title: Text(
                    msg["content"],
                    style: TextStyle(color: Colors.white),
                  ),
                );
              },
            ),
          ),
          Row(
            children: [
              Expanded(
                child: TextField(
                  controller: controller,
                  style: TextStyle(color: Colors.white),
                ),
              ),
              IconButton(
                icon: Icon(Icons.send, color: Colors.yellow),
                onPressed: send,
              )
            ],
          )
        ],
      ),
    );
  }
}