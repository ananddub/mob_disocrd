import 'package:flutter/widgets.dart';
import 'package:mob_disocrd/data/database/database.dart';
import 'package:mob_disocrd/data/socket/chat/constants/chat_constants.dart';
import 'package:mob_disocrd/data/socket/chat/handlers/event_handler.dart';
import 'package:mob_disocrd/data/socket/chat/services/message_service.dart';
import 'package:mob_disocrd/data/socket/socket.dart';
import 'package:mob_disocrd/data/repo/tables.dart';
import 'package:phoenix_wings/phoenix_wings.dart';

/// Main WebSocket manager for chat functionality
class ChatSocket {
  ChatSocket._();

  static PhoenixChannel? _channel;
  static PhoenixChannel? get channel => _channel;

  static bool _initialized = false;
  static bool get isInitialized => _initialized;

  static ChatEventHandler? _eventHandler;

  /// Initialize the chat socket connection
  static Future<void> init() async {
    if (_initialized || _channel != null) return;

    final mainUser = await Tables.user.getMainUser().getSingleOrNull();

    if (mainUser == null) {
      debugPrint('ChatSocket: No main user found');
      return;
    }

    final channelName = 'chat:${mainUser.id}';
    _channel = Phoenix.createChannel(channelName, {});
    _channel!.join();

    _eventHandler = ChatEventHandler();
    await _eventHandler!.init(_channel!);

    _setupDatabaseListeners();

    _initialized = true;
    debugPrint('ChatSocket: Initialized for user ${mainUser.id}');
  }

  /// Setup database listeners for undelivered messages
  static void _setupDatabaseListeners() {
    Tables.user.getMainUser().watchSingleOrNull().listen((user) {
      if (user == null) return;

      Tables.message.getMainUserMessagesUndelivered().watch().listen((messages) {
        for (final message in messages) {
          _sendUndeliveredMessage(message);
        }
      });
    });
  }

  /// Send undelivered message to server
  static void _sendUndeliveredMessage(dynamic message) {
    push(ChatEventType.sendMessage, message.toJson());
    ChatMessageService.instance.markAsDelivered(message.id);
  }

  /// Send a new message
  static Future<void> sendMessage(
    String content,
    int friendId, {
    int? replyToMessageId,
  }) async {
    await ChatMessageService.instance.sendMessage(
      content,
      friendId,
      replyToMessageId: replyToMessageId,
    );
  }

  /// Get user data including friends list
  static Future<({UserData user, List<FreindData> friends})?> getUserData() async {
    return await _eventHandler?.controller.getUserDataWithFriends();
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
    debugPrint('ChatSocket: Disconnected');
  }
}
