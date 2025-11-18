import 'package:flutter/widgets.dart';
import 'package:mob_disocrd/data/pheonix/user/constants/user_constants.dart';
import 'package:mob_disocrd/data/pheonix/user/controllers/user_controller.dart';
import 'package:phoenix_wings/phoenix_wings.dart';

/// Simple event handler for user socket
class UserEventHandler {
  UserController? _controller;

  /// Initialize and setup all listeners
  Future<void> init(PhoenixChannel channel) async {
    _controller = UserController();

    // Setup all socket listeners
    channel.on(UserEventType.online, (data, event, ref) {
      if (data != null) _controller?.onUserOnline(data);
    });

    channel.on(UserEventType.offline, (data, event, ref) {
      if (data != null) _controller?.onUserOffline(data);
    });

    channel.on(UserEventType.request, (data, event, ref) {
      if (data != null) _controller?.onFriendRequest(data);
    });

    channel.on(UserEventType.accept, (data, event, ref) {
      if (data != null) _controller?.onFriendAccept(data);
    });

    channel.on(UserEventType.block, (data, event, ref) {
      if (data != null) _controller?.onFriendBlock(data);
    });

    channel.on(UserEventType.reject, (data, event, ref) {
      if (data != null) _controller?.onFriendReject(data);
    });

    channel.on(UserEventType.update, (data, event, ref) {
      if (data != null) _controller?.onUserUpdate(data);
    });

    channel.on(UserEventType.onlineList, (data, event, ref) {
      if (data != null) _controller?.onOnlineList(data);
    });

    debugPrint('UserEventHandler: All listeners setup');
  }

  /// Get controller instance
  UserController? get controller => _controller;

  /// Dispose
  void dispose() {
    _controller = null;
  }
}
