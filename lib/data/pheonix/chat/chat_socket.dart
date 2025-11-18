import 'package:mob_disocrd/data/pheonix/chat/event/chat_routes.dart';
import 'package:mob_disocrd/data/pheonix/connection/channel.dart';
import 'package:mob_disocrd/data/pheonix/connection/conn.dart';

/// Main WebSocket manager for chat functionality
class ChatSocket {
  ChatSocket._();

  static SocketChannel? channel;

  static Future<void> init() async {
    if (channel != null) return;
    channel = await SocketConnection.createChannel("chat");
    ChatEvent(channel).init();
  }
}
