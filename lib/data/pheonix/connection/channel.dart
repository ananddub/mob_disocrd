import 'package:mob_disocrd/data/pheonix/connection/model/payload.dart';
import 'package:phoenix_wings/phoenix_wings.dart';

class SocketChannel {
  final PhoenixChannel channel;
  final int userId;
  final String name;
  final String topic;
  SocketChannel(this.channel, this.userId, this.name, this.topic);

  void push(String event, SocketPayload payload) {
    channel.push(event: event, payload: payload.toJson());
  }

  void on(String message, void Function(dynamic payload) onData) {
    channel.on(message, (payload, _ref, _ref2) {
      onData(payload);
    });
  }

  void off(String message) {
    channel.off(message);
  }

  void pushToChannel(String event, SocketPayload payload) {
    channel.push(event: event, payload: payload.toJson());
  }

  void leave() {
    channel.leave();
  }
}
