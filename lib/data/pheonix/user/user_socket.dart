import 'package:mob_disocrd/data/pheonix/connection/channel.dart';
import 'package:mob_disocrd/data/pheonix/connection/conn.dart';

/// Main WebSocket manager for user functionality
class UserSocket {
  static SocketChannel? channel;

  static Future<void> init() async {
    if (channel != null) return;
    channel = await SocketConnection.createChannel("user");
    // ChatEvent(channel).init();
  }
}
