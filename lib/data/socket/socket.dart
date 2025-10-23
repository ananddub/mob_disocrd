import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:mob_disocrd/data/database/database.dart';
import 'package:mob_disocrd/data/repo/service.dart';
import 'package:mob_disocrd/data/socket/model/user.dart';
import 'package:phoenix_wings/phoenix_wings.dart';

class Phoenix {
  static final String url = "ws://192.168.1.4:4000/socket/websocket";
  static  PhoenixSocket? socket;  

  static Future<void> init() async {
    if (socket != null) return;
    print("Initializing Phoenix Socket...");
    final value = await getUserData();
    socket = PhoenixSocket(url, socketOptions: PhoenixSocketOptions(
      params: {
        'user':jsonEncode(value['user']),
        'friends':jsonEncode(value['friends']),
      },
    ));
    await socket!.connect();
  }
  static PhoenixChannel createChannel(String topic, Map<String, dynamic> data) {
    return socket!.channel(topic, data);
  }
  // Auto initialization when class is first accessed
  static final Future<bool> _initialized = init().then((_) => true);
  // Method to ensure initialization is complete before using socket
  static Future<void> ensureInitialized() async {
    await _initialized;
  }
 static Future<Map<String, dynamic>> getUserData() async {
  final userService = Services.user;
  final friendService = Services.friend;
    final user = await userService.getMainUser().getSingle();
    final friends = await friendService.getFreindsOnly().get();
    final nonNullableFriends = friends
        .where((friend) => friend != null)
        .cast<FreindData>()
        .toList();
    return {
      'user': user!,
      'friends': nonNullableFriends,
    };
  }
}
