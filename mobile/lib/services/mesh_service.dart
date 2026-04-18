import 'package:nearby_connections/nearby_connections.dart';
import '../models/message_model.dart';
import 'dart:typed_data';

class MeshService {
  final Nearby _nearby = Nearby();
  final Strategy strategy = Strategy.P2P_CLUSTER;

  List<String> connectedDevices = [];
  Set<String> seenMessages = {};

  void startMesh() async {

    await _nearby.startAdvertising(
      "HERO",
      strategy,
      onConnectionInitiated: (id, info) {
        _nearby.acceptConnection(id,
            onPayLoadRecieved: (id, payload) => _handleMessage(payload));
      },
      onConnectionResult: (id, status) {
        connectedDevices.add(id);
      },
      onDisconnected: (id) {
        connectedDevices.remove(id);
      },
    );

    await _nearby.startDiscovery(
      "HERO",
      strategy,
      onEndpointFound: (id, name, serviceId) {
        _nearby.requestConnection(
          "HERO",
          id,
          onConnectionInitiated: (id, info) {
            _nearby.acceptConnection(id,
                onPayLoadRecieved: (id, payload) =>
                    _handleMessage(payload));
          },
          onConnectionResult: (id, status) {
            connectedDevices.add(id);
          },
          onDisconnected: (id) {
            connectedDevices.remove(id);
          },
        );
      },
      onEndpointLost: (id) {},
    );
  }

  void sendMessage(Message msg) {
    for (var device in connectedDevices) {
      _nearby.sendBytesPayload(
    device,
        Uint8List.fromList(msg.encode().codeUnits),);
    }
  }

  void _handleMessage(Payload payload) {
    final data = String.fromCharCodes(payload.bytes!);
    Message msg = Message.decode(data);

    if (seenMessages.contains(msg.id)) return;
    seenMessages.add(msg.id);

    msg.hops++;

    if (msg.hops < 5) {
      sendMessage(msg);
    }
  }
}