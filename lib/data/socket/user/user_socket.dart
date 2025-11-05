import 'package:flutter/widgets.dart';
import 'package:mob_disocrd/data/socket/socket.dart';
import 'package:mob_disocrd/data/socket/user/constants/user_constants.dart';
import 'package:mob_disocrd/data/socket/user/controllers/user_controller.dart';
import 'package:mob_disocrd/data/socket/user/handlers/user_event_handler.dart';
import 'package:phoenix_wings/phoenix_wings.dart';

/// Main WebSocket manager for user functionality
class UserSocket {
  UserSocket._();

  static PhoenixChannel? _channel;
  static PhoenixChannel? get channel => _channel;

  static bool _initialized = false;
  static bool get isInitialized => _initialized;

  static UserEventHandler? _eventHandler;

  /// Initialize the user socket connection
  static Future<void> init() async {
    if (_initialized || _channel != null) return;

    final tempController = UserController();
    final userData = await tempController.getUserSocketData();

    if (userData == null) {
      debugPrint('UserSocket: No user data found');
      return;
    }

    final channelName = 'user:${userData.user.id}';
    _channel = Phoenix.createChannel(channelName, userData.toJson());
    final push = _channel!.join();

       _eventHandler = UserEventHandler();
    await _eventHandler!.init(_channel!);

    _setupDatabaseListeners();

    _initialized = true;
    debugPrint('UserSocket: Initialized for user ${userData.user.id}');
  }

  /// Setup database listeners for user updates
  static void _setupDatabaseListeners() {
    final controller = _eventHandler?.controller;
    if (controller == null) return;

    controller.watchMainUser().listen((user) {
      if (user != null) {
        push(UserEventType.update, user.toJson());
      }
    });
  }

  /// Send friend request
  static void sendFriendRequest(int friendId) {
    push(UserEventType.request, {'friend_id': friendId});
  }

  /// Push data to socket
  static void push(String topic, Map<String, dynamic> payload) {
    _channel?.push(event: topic, payload: payload);
  }

  /// Cleanup and reset socket state
  static void _cleanup() {
    _eventHandler?.dispose();
    _eventHandler = null;
    _channel = null;
    _initialized = false;
  }

  /// Disconnect and cleanup
  static Future<void> disconnect() async {
    if (_channel != null) {
      await _channel!.leave();
    }
    _cleanup();
    debugPrint('UserSocket: Disconnected');
  }
}
