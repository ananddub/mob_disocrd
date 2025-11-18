import 'package:flutter/foundation.dart';
import 'package:mob_disocrd/data/pheonix/connection/channel.dart';
import 'package:mob_disocrd/data/repo/tables.dart';
import 'package:phoenix_wings/phoenix_wings.dart';

class SocketConnection {
  static PhoenixSocket? phoenixSocket;
  static Future<void> pheonxSocketInit(String host) async {
    if (phoenixSocket != null) return;
    final String? userId = (await Tables.user.getMainUser().getSingleOrNull())
        ?.id
        .toString();

    // "ws://192.168.1.7:3000/socket/websocket",
    final phsocket = await PhoenixSocket(
      host,
      socketOptions: PhoenixSocketOptions(params: {"user_id": userId!}),
    );
    await phsocket.connect();
    debugPrint('Phoenix Socket connected for user $userId');
    phoenixSocket = phsocket;
  }

  static Future<String> getMainUserTopic(String name) async {
    final mainUser = await Tables.user.getMainUser().getSingleOrNull();
    if (mainUser == null) {
      throw Exception('No main user found');
    }
    return '${name}:${mainUser.id}';
  }

  static Future<SocketChannel> createChannel(String topic) async {
    if (phoenixSocket == null) {
      //:TODO change host
      await pheonxSocketInit("ws://192.168.1.7:3000/socket/websocket");
    }
    final tmptopic = await getMainUserTopic(topic);
    final mainUser = await Tables.user.getMainUser().getSingleOrNull();
    final channel = phoenixSocket!.channel(tmptopic, {});
    channel
        .join()
        ?.receive("ok", (_) {
          debugPrint('Joined channel: $tmptopic');
        })
        .receive("error", (_) {
          debugPrint('Failed to join channel: $tmptopic');
        });

    return SocketChannel(channel, mainUser!.id, topic, tmptopic);
  }

  void pushToChannel({
    required String topic,
    required String event,
    required Map<String, dynamic> payload,
  }) {
    final channel = phoenixSocket?.channel(topic, {});
    channel?.push(event: event, payload: payload);
  }

  static void dispose() {
    phoenixSocket?.disconnect();
    phoenixSocket = null;
  }
}
